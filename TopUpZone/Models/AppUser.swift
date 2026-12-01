import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift
struct AppUser: Codable {
    @DocumentID var id: String?
    let email: String
    var walletBalance: Double
}
