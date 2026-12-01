import Foundation

enum JSONLoader {
    static func load<T: Decodable>(_ filename: String, as type: T.Type) -> T {
        guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
            fatalError("Couldn't find \(filename).json in bundle.")
        }
        guard let data = try? Data(contentsOf: url) else {
            fatalError("Couldn't load \(filename).json from bundle.")
        }
        let decoder = JSONDecoder()
        guard let decoded = try? decoder.decode(T.self, from: data) else {
            fatalError("Couldn't decode \(filename).json as \(T.self).")
        }
        return decoded
    }
}
