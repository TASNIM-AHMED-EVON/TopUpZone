import SwiftUI

struct PackageListView: View {
    @EnvironmentObject var catalog: CatalogStore
    let game: Game

    var body: some View {
        List(catalog.packages(for: game.id)) { package in
            NavigationLink(value: package) {
                HStack {
                    Text(package.title)
                    Spacer()
                    Text("$\(package.price, specifier: "%.2f")")
                        .foregroundColor(.secondary)
                }
            }
        }
        .navigationTitle(game.name)
        .navigationDestination(for: GamePackage.self) { package in
            CheckoutView(game: game, package: package)
        }
    }
}
