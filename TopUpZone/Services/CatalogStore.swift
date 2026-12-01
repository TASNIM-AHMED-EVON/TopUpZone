import Foundation

final class CatalogStore: ObservableObject {
    @Published var games: [Game] = []
    @Published var packages: [GamePackage] = []

    init() {
        games = JSONLoader.load("games", as: [Game].self)
        packages = JSONLoader.load("packages", as: [GamePackage].self)
    }

    func packages(for gameId: String) -> [GamePackage] {
        packages.filter { $0.gameId == gameId }
    }
}
