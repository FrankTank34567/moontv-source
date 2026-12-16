import Foundation

/// Minimal CEA-708 (DTVCC) caption decoder: **service 1 (primary caption service) only**.
///
/// Stations that send only CEA-708, with no 608 compatibility bytes in field 1, otherwise show no
/// captions at all. This decodes the common subset a translated or native 708 caption stream uses and
/// hands the tap the same `CEA608Decoder.Action`s the 608 decoder does, so both feed one cue buffer.
///
/// Input is the `cc_data` triplets in presentation order (the reorder buffer's output on the producer
/// path, decoded-frame order on the SW path): cc_type 3 starts a caption channel packet (its first byte
/// is the packet header: 2-bit sequence number + 6-bit size code, size = code * 2 bytes including the
/// header, code 0 = 128), cc_type 2 continues it. A complete packet is split into service blocks
/// (3-bit service number + 5-bit block size; service 7 takes an extended service number from the next
/// byte); only service 1's blocks are interpreted.
///
/// Implemented: C0 (NUL, ETX, BS, FF, CR, HCR, EXT1, P16 skipped), G0 (ASCII, 0x7F = ♪), G1 (Latin-1),
/// EXT1 + G2 (the defined symbols) / G3 (0xA0 [CC] as a space) / C2 / C3 skipped at their spec lengths,
/// and the C1 window commands CW0-7, CLW, DSW, HDW, TGW, DLW, DLY/DLC (ignored, never block), RST,
/// SPA/SPC (parsed, ignored), SPL (pen row/column), SWA (parsed, ignored), DF0-7 (visible, priority,
/// vertical anchor, row/column count). Each window keeps a text grid (up to 15 rows x 42 columns) and
/// a pen; CR on the last row scrolls the window up one row (roll-up).
///
/// Not implemented: pen colours/styles/sizes, window fill/border, horizontal positioning and anchor
/// points, justification, print/scroll direction other than left-to-right / bottom-to-top, word wrap,
/// delay timing (DLY is ignored, so delayed text shows at once), packet sequence-number checks,
/// services 2-63, P16 characters, G3 beyond [CC]. Not thread-safe (the tap's lock guards it).
///
/// Rendering is emitted at flush points only (ETX, CR, HCR, FF, BS, SPL and every window command), once
/// per packet, as the 608 decoder emits per completed line rather than per character: the visible
/// windows, ordered top to bottom by vertical anchor (then priority, then id), their non-empty rows
/// trimmed and joined with "\n". An unchanged rendering is not re-emitted; nothing visible emits
/// `.clear`.
final class CEA708Decoder {

    typealias Action = CEA608Decoder.Action

    static let maxRows = 15
    static let maxColumns = 42
    /// The service this decoder renders (the primary caption service).
    static let service = 1

    struct Window {
        var visible = false
        var priority = 0
        /// Vertical anchor as a fraction of the screen height (0 = top), for ordering only.
        var anchorVertical = 0.0
        var rowCount = 1
        var columnCount = CEA708Decoder.maxColumns
        var penRow = 0
        var penColumn = 0
        var grid: [[Character]] = [CEA708Decoder.blankRow()]
    }

    /// The eight windows of service 1; nil = not defined (or deleted).
    private var windows: [Window?] = Array(repeating: nil, count: 8)
    private var currentWindow = 0

    // Caption channel packet assembly.
    private var packet: [UInt8] = []
    private var packetSize = 0

    /// A command in the current service block reached a flush point.
    private var needsEmit = false
    private var lastRendered = ""

    private static func blankRow() -> [Character] {
        [Character](repeating: " ", count: maxColumns)
    }

    /// Clear all state (seek discontinuity / re-anchor).
    func reset() {
        windows = Array(repeating: nil, count: 8)
        currentWindow = 0
        packet.removeAll(keepingCapacity: true)
        packetSize = 0
        needsEmit = false
        lastRendered = ""
    }

    /// Feed one valid `cc_data` triplet. Types other than 2 (DTVCC data) and 3 (DTVCC packet start)
    /// are ignored. Returns 0+ actions to apply at the triplet's PTS.
    func feed(type: UInt8, _ b0: UInt8, _ b1: UInt8) -> [Action] {
        var out: [Action] = []
        switch type {
        case 3:
            // A new start ends any packet still in progress: decode the whole service blocks it holds.
            if !packet.isEmpty { out += processPacket(packet) }
            packet.removeAll(keepingCapacity: true)
            let code = Int(b0 & 0x3F)
            packetSize = code == 0 ? 128 : code * 2
            packet.append(b0)
            packet.append(b1)
        case 2:
            guard !packet.isEmpty else { return [] }   // continuation without a start: drop
            packet.append(b0)
            packet.append(b1)
        default:
            return []
        }
        if packet.count >= packetSize {
            out += processPacket(Array(packet.prefix(packetSize)))
            packet.removeAll(keepingCapacity: true)
        }
        return out
    }

    /// Flush after EOF: decode any partial packet and emit a pending rendering.
    func flush() -> [Action] {
        var out: [Action] = []
        if !packet.isEmpty { out += processPacket(packet) }
        packet.removeAll(keepingCapacity: true)
        return out + emitIfChanged()
    }

    // MARK: - Packet / service block layer

    /// `bytes[0]` is the packet header; service blocks follow. A block that claims more bytes than the
    /// packet holds is malformed: it and the rest of the packet are dropped. One packet is one instant,
    /// so a flush point anywhere in it emits once, after the whole packet.
    private func processPacket(_ bytes: [UInt8]) -> [Action] {
        var i = 1
        while i < bytes.count {
            let header = bytes[i]
            i += 1
            var service = Int(header >> 5)
            let blockSize = Int(header & 0x1F)
            if service == 0 { break }   // null service header: the rest is padding
            if service == 7, blockSize != 0 {
                guard i < bytes.count else { break }
                service = Int(bytes[i] & 0x3F)
                i += 1
            }
            if blockSize == 0 { continue }
            guard i + blockSize <= bytes.count else { break }
            if service == Self.service {
                decodeServiceBlock(bytes[i..<(i + blockSize)])
            }
            i += blockSize
        }
        guard needsEmit else { return [] }
        needsEmit = false
        return emitIfChanged()
    }

    /// Interpret one service-1 block. A command truncated by the end of the block is dropped.
    private func decodeServiceBlock(_ block: ArraySlice<UInt8>) {
        let b = Array(block)
        var i = 0
        while i < b.count {
            let c = b[i]
            switch c {
            case 0x00...0x1F:
                guard let used = handleC0(b, i) else { return }
                i += used
            case 0x20...0x7F:
                writeChar(c == 0x7F ? "♪" : Character(Unicode.Scalar(c)))
                i += 1
            case 0x80...0x9F:
                guard let used = handleC1(b, i) else { return }
                i += used
            default:   // 0xA0...0xFF: G1 = Latin-1
                writeChar(Character(Unicode.Scalar(c)))
                i += 1
            }
        }
    }

    /// Returns the bytes consumed, or nil when the command runs past the block.
    private func handleC0(_ b: [UInt8], _ i: Int) -> Int? {
        let c = b[i]
        switch c {
        case 0x03:   // ETX
            needsEmit = true
            return 1
        case 0x08:   // BS
            backspace()
            return 1
        case 0x0C:   // FF: clear the window, pen to (0,0)
            modifyCurrent { w in
                w.grid = Array(repeating: Self.blankRow(), count: w.rowCount)
                w.penRow = 0; w.penColumn = 0
            }
            needsEmit = true
            return 1
        case 0x0D:   // CR
            carriageReturn()
            return 1
        case 0x0E:   // HCR: clear the current row, pen to its start
            modifyCurrent { w in
                w.grid[w.penRow] = Self.blankRow()
                w.penColumn = 0
            }
            needsEmit = true
            return 1
        case 0x10:   // EXT1
            guard i + 1 < b.count else { return nil }
            guard let used = handleExtended(b, i + 1) else { return nil }
            return 1 + used
        case 0x00...0x0F:
            return 1
        case 0x11...0x17:
            return i + 2 <= b.count ? 2 : nil
        default:   // 0x18...0x1F (P16 and reserved): two parameter bytes; P16 characters not rendered
            return i + 3 <= b.count ? 3 : nil
        }
    }

    /// The code after EXT1 at `b[j]`; returns the bytes consumed from `j`.
    private func handleExtended(_ b: [UInt8], _ j: Int) -> Int? {
        let c = b[j]
        let remaining = b.count - j
        switch c {
        case 0x00...0x1F:   // C2: 0, 1, 2 or 3 parameter bytes
            let len = 1 + (c <= 0x07 ? 0 : c <= 0x0F ? 1 : c <= 0x17 ? 2 : 3)
            return len <= remaining ? len : nil
        case 0x20...0x7F:   // G2
            if let ch = Self.g2[c] { writeChar(ch) }
            return 1
        case 0x80...0x9F:   // C3
            if c <= 0x87 { return 5 <= remaining ? 5 : nil }
            if c <= 0x8F { return 6 <= remaining ? 6 : nil }
            // Variable-length: the next byte carries the length in its low 5 bits.
            guard remaining >= 2 else { return nil }
            let len = 2 + Int(b[j + 1] & 0x1F)
            return len <= remaining ? len : nil
        default:   // G3: 0xA0 is the [CC] icon; the rest are reserved
            if c == 0xA0 { writeChar(" ") }
            return 1
        }
    }

    /// Returns the bytes consumed, or nil when the command's parameters run past the block.
    private func handleC1(_ b: [UInt8], _ i: Int) -> Int? {
        let c = b[i]
        let paramCount: Int
        switch c {
        case 0x80...0x87, 0x8E, 0x8F, 0x93...0x96: paramCount = 0
        case 0x88...0x8D: paramCount = 1
        case 0x90, 0x92: paramCount = 2
        case 0x91: paramCount = 3
        case 0x97: paramCount = 4
        default: paramCount = 6   // 0x98...0x9F DefineWindow
        }
        guard i + paramCount < b.count else { return nil }
        let p = Array(b[(i + 1)..<(i + 1 + paramCount)])

        switch c {
        case 0x80...0x87:   // CWn
            currentWindow = Int(c - 0x80)
        case 0x88:   // CLW
            forEach(in: p[0]) { w in
                w.grid = Array(repeating: Self.blankRow(), count: w.rowCount)
            }
            needsEmit = true
        case 0x89:   // DSW
            forEach(in: p[0]) { $0.visible = true }
            needsEmit = true
        case 0x8A:   // HDW
            forEach(in: p[0]) { $0.visible = false }
            needsEmit = true
        case 0x8B:   // TGW
            forEach(in: p[0]) { $0.visible.toggle() }
            needsEmit = true
        case 0x8C:   // DLW
            for id in 0..<8 where (p[0] >> id) & 1 == 1 { windows[id] = nil }
            needsEmit = true
        case 0x8D, 0x8E:   // DLY / DLC: delay timing not implemented; processing never blocks
            break
        case 0x8F:   // RST
            windows = Array(repeating: nil, count: 8)
            currentWindow = 0
            needsEmit = true
        case 0x92:   // SPL: row (4 bits), column (6 bits)
            let row = Int(p[0] & 0x0F), col = Int(p[1] & 0x3F)
            modifyCurrent { w in
                w.penRow = min(row, w.rowCount - 1)
                w.penColumn = min(col, Self.maxColumns - 1)
            }
            needsEmit = true
        case 0x98...0x9F:
            defineWindow(Int(c - 0x98), p)
            needsEmit = true
        default:   // SPA, SPC, SWA, reserved: parsed and ignored
            break
        }
        return 1 + paramCount
    }

    /// DFn. Creates the window (blank, pen at 0,0) or updates an existing one, keeping its text; a
    /// shrunk row count keeps the bottom rows. Also makes it the current window.
    private func defineWindow(_ id: Int, _ p: [UInt8]) {
        let visible = (p[0] & 0x20) != 0
        let priority = Int(p[0] & 0x07)
        let relative = (p[1] & 0x80) != 0
        let av = Double(p[1] & 0x7F)
        let rows = min(Self.maxRows, Int(p[3] & 0x0F) + 1)
        let cols = min(Self.maxColumns, Int(p[4] & 0x3F) + 1)

        var w = windows[id] ?? Window()
        if windows[id] == nil {
            w.grid = Array(repeating: Self.blankRow(), count: rows)
        } else if rows < w.grid.count {
            let drop = w.grid.count - rows
            w.grid.removeFirst(drop)
            w.penRow = max(0, w.penRow - drop)
        } else if rows > w.grid.count {
            w.grid += Array(repeating: Self.blankRow(), count: rows - w.grid.count)
        }
        w.visible = visible
        w.priority = priority
        w.anchorVertical = relative ? av / 100 : av / 75
        w.rowCount = rows
        w.columnCount = cols
        w.penRow = min(w.penRow, rows - 1)
        windows[id] = w
        currentWindow = id
    }

    // MARK: - Window helpers

    private func modifyCurrent(_ body: (inout Window) -> Void) {
        guard var w = windows[currentWindow] else { return }
        body(&w)
        windows[currentWindow] = w
    }

    private func forEach(in bitmap: UInt8, _ body: (inout Window) -> Void) {
        for id in 0..<8 where (bitmap >> id) & 1 == 1 {
            guard var w = windows[id] else { continue }
            body(&w)
            windows[id] = w
        }
    }

    /// Characters past the 42nd column are dropped (no word wrap). The window's own column count is
    /// not enforced: a short definition with column lock off must not swallow text.
    private func writeChar(_ ch: Character) {
        modifyCurrent { w in
            guard w.penColumn < Self.maxColumns else { return }
            w.grid[w.penRow][w.penColumn] = ch
            w.penColumn += 1
        }
    }

    private func backspace() {
        modifyCurrent { w in
            guard w.penColumn > 0 else { return }
            w.penColumn -= 1
            w.grid[w.penRow][w.penColumn] = " "
        }
        needsEmit = true
    }

    /// Pen to the start of the next row; on the last row the window scrolls up one row.
    private func carriageReturn() {
        modifyCurrent { w in
            w.penColumn = 0
            if w.penRow + 1 < w.rowCount {
                w.penRow += 1
            } else {
                w.grid.removeFirst()
                w.grid.append(Self.blankRow())
            }
        }
        needsEmit = true
    }

    // MARK: - Rendering

    private func emitIfChanged() -> [Action] {
        let rendered = render()
        guard rendered != lastRendered else { return [] }
        lastRendered = rendered
        return [rendered.isEmpty ? .clear : .display(rendered)]
    }

    private func render() -> String {
        let shown = (0..<8).compactMap { id -> (Int, Window)? in
            guard let w = windows[id], w.visible else { return nil }
            return (id, w)
        }.sorted { a, b in
            if a.1.anchorVertical != b.1.anchorVertical { return a.1.anchorVertical < b.1.anchorVertical }
            if a.1.priority != b.1.priority { return a.1.priority < b.1.priority }
            return a.0 < b.0
        }
        return shown
            .flatMap { $0.1.grid }
            .map { String($0).replacingOccurrences(of: "\u{00A0}", with: " ")
                             .trimmingCharacters(in: CharacterSet(charactersIn: " ")) }
            .filter { !$0.isEmpty }
            .joined(separator: "\n")
    }

    // MARK: - Character tables

    /// G2 (after EXT1), the defined code points (CEA-708 7.1.8). Transparent spaces render as spaces.
    static let g2: [UInt8: Character] = [
        0x20: " ", 0x21: "\u{00A0}", 0x25: "…", 0x2A: "Š", 0x2C: "Œ",
        0x30: "█", 0x31: "‘", 0x32: "’", 0x33: "“", 0x34: "”", 0x35: "•",
        0x39: "™", 0x3A: "š", 0x3C: "œ", 0x3D: "℠", 0x3F: "Ÿ",
        0x76: "⅛", 0x77: "⅜", 0x78: "⅝", 0x79: "⅞",
        0x7A: "│", 0x7B: "┐", 0x7C: "└", 0x7D: "─", 0x7E: "┘", 0x7F: "┌",
    ]
}
