import Testing
@testable import RoozbanData

@Suite struct RoozbanDataTests {
    @Test func cTargetLinks() {
        #expect(RoozbanData.nativeVersion == 0)
    }
}
