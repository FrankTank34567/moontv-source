import Foundation
import os

// iOS twins of `MoonTvLog` and two `MoonTvMemoryMonitor` readings, added
// 2026-09-27 (iPhone/iPad Phase 0).
//
// Why this file exists: the iOS Runner compiles some Swift straight out of the
// tvOS tree (tvos/Runner/Playback/Aether/*.swift and
// tvos/Runner/AppleTvPreviewChannel.swift; see ios/scripts/wire_ios_player.rb).
// Since mid-September those files call `MoonTvLog` and `MoonTvMemoryMonitor`,
// which are declared in tvos/Runner/AppDelegate.swift. The iOS target cannot
// compile that file (it is the tvOS app delegate), so the iOS build failed with
// "cannot find 'MoonTvLog' in scope". Phase 0 must not change the TV app, so
// the tvOS declarations stay where they are and iOS gets its own copies with
// the same names and signatures.
//
// Keep these in step with tvos/Runner/AppDelegate.swift. The differences are
// deliberate: on iOS a probe is DEBUG only and goes to the unified log alone
// (there is no `MoonTvProbeForwarder` or profile-build probe switch here), and
// the memory monitor is only the two readings the shared files call, not the
// tvOS channel host.
enum MoonTvLog {
    /// For messages that can carry something of the viewer's: a file path, a
    /// URL, a title, a search query. Left at Logger's default privacy.
    static let media = Logger(subsystem: "com.moontv.app", category: "media")

    /// Diagnostic probes: debug builds only on iOS, absent from release.
    @inline(__always)
    static func probe(_ message: @autoclosure () -> String) {
        #if DEBUG
            let line = message()
            probeLogger.log("\(line, privacy: .public)")
        #endif
    }

    static let probeLogger = Logger(subsystem: "com.moontv.app", category: "probe")

    /// Memory warnings, numbers only.
    static let memory = Logger(subsystem: "com.moontv.app", category: "memory")

    /// True when [probe] writes anything.
    static var probesEnabled: Bool {
        #if DEBUG
            return true
        #else
            return false
        #endif
    }
}

enum MoonTvMemoryMonitor {
    /// `os_proc_available_memory()`: bytes this process may still use before
    /// the system limit. iOS 13 and later.
    static func availableBytes() -> Int64 {
        #if os(macOS)
            // No per-process limit on the Mac (the Mac target shares this
            // file since round 9): -1 MB in a probe line means "not measured".
            return -(1 << 20)
        #else
            Int64(os_proc_available_memory())
        #endif
    }

    /// The process's `phys_footprint` in bytes; nil if the kernel call fails.
    /// Same read as the tvOS `MoonTvMemoryMonitor.footprintBytes()`.
    static func footprintBytes() -> Int64? {
        var info = task_vm_info_data_t()
        var count = mach_msg_type_number_t(
            MemoryLayout<task_vm_info_data_t>.size / MemoryLayout<integer_t>.size)
        let kr = withUnsafeMutablePointer(to: &info) {
            $0.withMemoryRebound(to: integer_t.self, capacity: Int(count)) {
                task_info(mach_task_self_, task_flavor_t(TASK_VM_INFO), $0, &count)
            }
        }
        guard kr == KERN_SUCCESS else { return nil }
        return Int64(info.phys_footprint)
    }
}
