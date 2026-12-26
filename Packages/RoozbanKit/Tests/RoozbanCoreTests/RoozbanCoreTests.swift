import Testing
@testable import RoozbanCore

@Suite struct RoozbanCoreTests {
    @Test func appNameIsPersianWithCorrectLetters() {
        #expect(RoozbanCore.appName == "\u{0631}\u{0648}\u{0632}\u{0628}\u{0627}\u{0646}")
        #expect(!RoozbanCore.appName.unicodeScalars.contains("\u{064A}"))
    }
}
