import Foundation

struct Game: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let logo: String        // asset name or URL string
    let currencyName: String // e.g. "Diamonds"
}
