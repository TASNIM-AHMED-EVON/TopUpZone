import SwiftUI
import FirebaseAuth
import FirebaseFirestore
import FirebaseFirestoreSwift

struct CheckoutView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @Environment(\.dismiss) var dismiss

    let game: Game
    let package: GamePackage

    @State private var playerId = ""
    @State private var paymentMethod = "Wallet"
    @State private var promoCode = ""
    @State private var isPlacingOrder = false
    @State private var errorMessage: String?
    @State private var showSuccess = false

    let paymentMethods = ["Wallet", "Credit Card", "Mobile Banking"]

    var body: some View {
        Form {
            Section("Order Summary") {
                LabeledContent("Game", value: game.name)
                LabeledContent("Package", value: package.title)
                LabeledContent("Price", value: "$\(String(format: "%.2f", package.price))")
            }

            Section("Player Details") {
                TextField("Player ID", text: $playerId)
                    .keyboardType(.numberPad)
            }

            Section("Payment") {
                Picker("Payment Method", selection: $paymentMethod) {
                    ForEach(paymentMethods, id: \.self) { Text($0) }
                }
                TextField("Promo Code (optional)", text: $promoCode)
                    .autocapitalization(.allCharacters)
            }

            if let errorMessage {
                Text(errorMessage).foregroundColor(.red).font(.footnote)
            }

            Section {
                Button {
                    placeOrder()
                } label: {
                    if isPlacingOrder {
                        ProgressView()
                    } else {
                        Text("Confirm Purchase").bold()
                    }
                }
                .disabled(playerId.isEmpty || isPlacingOrder)
            }
        }
        .navigationTitle("Checkout")
        .alert("Order placed!", isPresented: $showSuccess) {
            Button("OK") { dismiss() }
        }
    }

    private func placeOrder() {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        isPlacingOrder = true
        errorMessage = nil

        Task {
            let order = Order(
                userId: uid,
                gameId: game.id,
                gameName: game.name,
                packageTitle: package.title,
                playerId: playerId,
                paymentMethod: paymentMethod,
                promoCode: promoCode.isEmpty ? nil : promoCode,
                amountPaid: package.price,
                status: "completed",
                createdAt: Date()
            )

            var canSave = true
            if paymentMethod == "Wallet" {
                canSave = await authVM.deductFromWallet(amount: package.price)
            }

            if canSave {
                do {
                    _ = try Firestore.firestore().collection("orders").addDocument(from: order)
                    isPlacingOrder = false
                    showSuccess = true
                } catch {
                    isPlacingOrder = false
                    errorMessage = "Could not save order."
                }
            } else {
                isPlacingOrder = false
                errorMessage = "Payment failed. Check your wallet balance."
            }
        }
    }
}
