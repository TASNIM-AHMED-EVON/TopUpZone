import SwiftUI

struct MainTabView: View {
    @StateObject private var catalog = CatalogStore()

    var body: some View {
        TabView {
            HomeView()
                .environmentObject(catalog)
                .tabItem { Label("Games", systemImage: "gamecontroller.fill") }

            OrderHistoryView()
                .tabItem { Label("Orders", systemImage: "clock.arrow.circlepath") }

            ProfileView()
                .tabItem { Label("Profile", systemImage: "person.circle.fill") }
        }
    }
}
