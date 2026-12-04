import Foundation

/// Injectable time source (house rule, see CONTRIBUTING.md): views
/// own the cadence, the clock stays swappable so a test never sleeps.
/// `nonisolated`: the module defaults to `MainActor` isolation, which would
/// otherwise make this protocol MainActor-isolated and stop a plain actor from
/// conforming to it (Swift 6.2, `InferIsolatedConformances`).
nonisolated protocol TickingClock: Sendable {
    func sleep(for duration: Duration) async throws
}

struct SystemTickingClock: TickingClock {
    func sleep(for duration: Duration) async throws {
        try await ContinuousClock().sleep(for: duration)
    }
}
