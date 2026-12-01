import SwiftUI
import FirebaseCore

@main
struct TopUpZoneApp: App {
    @StateObject private var authVM = AuthViewModel()
    @AppStorage("isDarkMode") private var isDarkMode: Bool = false

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(authVM)
                .preferredColorScheme(isDarkMode ? .dark : .light)
        }
    }
}
