import Foundation
import FirebaseAuth
import FirebaseFirestore
import FirebaseFirestoreSwift


@MainActor
final class AuthViewModel: ObservableObject {
    @Published var userSession: FirebaseAuth.User?
    @Published var errorMessage: String?
    @Published var walletBalance: Double = 0

    init() {
        self.userSession = Auth.auth().currentUser
        if userSession != nil {
            Task { await fetchWallet() }
        }
    }

    func signUp(email: String, password: String) async -> Bool {
        do {
            let user = try await AuthService.shared.signUp(email: email, password: password)
            userSession = user
            await createUserDocument(uid: user.uid, email: email)
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }

    func signIn(email: String, password: String) async -> Bool {
        do {
            let user = try await AuthService.shared.signIn(email: email, password: password)
            userSession = user
            await fetchWallet()
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }

    func signOut() {
        try? AuthService.shared.signOut()
        userSession = nil
        walletBalance = 0
    }

    private func createUserDocument(uid: String, email: String) async {
        let db = Firestore.firestore()
        let newUser = AppUser(email: email, walletBalance: 50.0)
        try? db.collection("users").document(uid).setData(from: newUser)
        walletBalance = 50.0
    }

    func fetchWallet() async {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        do {
            let snapshot = try await Firestore.firestore().collection("users").document(uid).getDocument()
            if let data = snapshot.data(), let balance = data["walletBalance"] as? Double {
                walletBalance = balance
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func deductFromWallet(amount: Double) async -> Bool {
        guard let uid = Auth.auth().currentUser?.uid else { return false }
        let ref = Firestore.firestore().collection("users").document(uid)
        do {
            try await ref.updateData(["walletBalance": FieldValue.increment(-amount)])
            walletBalance -= amount
            return true
        } catch {
            return false
        }
    }
}
