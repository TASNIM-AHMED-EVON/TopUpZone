import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift
struct Order: Identifiable, Codable, Hashable {
    @DocumentID var id: String?
    let userId: String
    let gameId: String
    let gameName: String
    let packageTitle: String
    let playerId: String
    let paymentMethod: String
    let promoCode: String?
    let amountPaid: Double
    let status: String        // "pending", "completed", "failed"
    let createdAt: Date
}
