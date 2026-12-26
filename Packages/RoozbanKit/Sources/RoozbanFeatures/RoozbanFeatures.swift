import Observation
import RoozbanCore

/// Placeholder view model proving `@Observable @MainActor` builds on every platform.
@Observable
@MainActor
public final class PlaceholderViewModel {
    public struct State: Equatable, Sendable {
        public var title: String
        public var taps: Int
    }

    public private(set) var state = State(title: RoozbanCore.appName, taps: 0)

    public init() {}

    public func tap() {
        state.taps += 1
    }
}
