import Foundation

struct GamePackage: Identifiable, Codable, Hashable {
    let id: String
    let gameId: String      // links back to Game.id
    let title: String       // e.g. "100 Diamonds"
    let amount: Int         // quantity of in-game currency
    let price: Double       // in your store's currency, e.g. USD
}
