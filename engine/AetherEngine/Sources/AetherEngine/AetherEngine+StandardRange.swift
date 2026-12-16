import Foundation

extension AetherEngine {
    /// Holds every engine's panel criteria in standard range (`true`), or gives each engine its own
    /// back (`false`). For a host that shows several pictures at once: its extra engines suppress their
    /// criteria (`LoadOptions.suppressDisplayCriteria`), and the one that does not would otherwise put
    /// the television in HDR for a picture a quarter of the screen wide, which costs the system render
    /// server about 450 MB on an Apple TV 4K (A12) and is what ran that box out of memory.
    ///
    /// While held, a load that would program HDR, Dolby Vision or HLG programs SDR at the same refresh
    /// rate and keeps its request; when the hold ends that request is written, so a picture taken full
    /// screen gets its own range back. The engine's "unchanged" skip (#133) stays true to what the panel
    /// shows, since every write goes through the same path. No-op off tvOS, where Match Content is off,
    /// and for an engine that never applied criteria. Does not create an engine.
    public static func holdStandardRange(_ on: Bool) {
        guard DisplayCriteriaController.standardRangeHeld != on else { return }
        DisplayCriteriaController.standardRangeHeld = on
        EngineLog.emit("[DisplayCriteria] standard-range hold \(on ? "ON" : "OFF")", category: .engine)
        for engine in engineRegistry.compactMap({ $0.engine }) {
            engine.displayCriteria.standardRangeHoldChanged()
        }
    }

    /// Whether `holdStandardRange(true)` is in force.
    public static var standardRangeIsHeld: Bool { DisplayCriteriaController.standardRangeHeld }
}
