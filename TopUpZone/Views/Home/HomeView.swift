import SwiftUI

struct HomeView: View {
    @EnvironmentObject var catalog: CatalogStore

    var body: some View {
        NavigationStack {
            List(catalog.games) { game in
                NavigationLink(value: game) {
                    HStack {
                        // Swap to Image(game.logo) once real assets are added
                        Image(systemName: "gamecontroller.fill")
                            .font(.title2)
                            .frame(width: 40)
                        VStack(alignment: .leading) {
                            Text(game.name).font(.headline)
                            Text("Currency: \(game.currencyName)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("TopUpZone")
            .navigationDestination(for: Game.self) { game in
                PackageListView(game: game)
            }
        }
    }
}
