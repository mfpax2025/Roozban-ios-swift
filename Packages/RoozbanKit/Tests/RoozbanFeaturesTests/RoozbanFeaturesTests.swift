import Observation
import Testing
@testable import RoozbanFeatures

@MainActor
@Suite struct RoozbanFeaturesTests {
    @Test func tapUpdatesState() {
        let model = PlaceholderViewModel()
        model.tap()
        #expect(model.state.taps == 1)
        #expect(model.state.title == "روزبان")
    }

    @Test func observationTrackingFiresOnChange() {
        let model = PlaceholderViewModel()
        nonisolated(unsafe) var changed = false
        withObservationTracking {
            _ = model.state
        } onChange: {
            changed = true
        }
        model.tap()
        #expect(changed)
    }
}
