import RoozbanCore
import SwiftUI

@main
struct RoozbanApp: App {
    var body: some Scene {
        WindowGroup {
            PlaceholderView()
        }
    }
}

/// Placeholder until the app shell arrives in iOS-11.
private struct PlaceholderView: View {
    var body: some View {
        Text(RoozbanCore.appName)
            .font(.largeTitle)
            .environment(\.layoutDirection, .rightToLeft)
    }
}
