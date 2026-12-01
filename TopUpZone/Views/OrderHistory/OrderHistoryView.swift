import SwiftUI
import FirebaseAuth
import FirebaseFirestore
import FirebaseFirestoreSwift

struct OrderHistoryView: View {
    @State private var orders: [Order] = []
    @State private var isLoading = true

    var body: some View {
        NavigationStack {
            Group {
                if isLoading {
                    ProgressView()
                } else if orders.isEmpty {
                    ContentUnavailableView("No orders yet", systemImage: "tray")
                } else {
                    List(orders) { order in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(order.gameName).font(.headline)
                                Spacer()
                                Text(order.status.capitalized)
                                    .font(.caption)
                                    .padding(.horizontal, 8).padding(.vertical, 2)
                                    .background(order.status == "completed" ? Color.green.opacity(0.2) : Color.orange.opacity(0.2))
                                    .cornerRadius(6)
                            }
                            Text(order.packageTitle).font(.subheadline)
                            Text("Player ID: \(order.playerId)")
                                .font(.caption).foregroundColor(.secondary)
                            Text(order.createdAt.formatted(date: .abbreviated, time: .shortened))
                                .font(.caption2).foregroundColor(.secondary)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Order History")
            .onAppear(perform: fetchOrders)
        }
    }

    private func fetchOrders() {
        guard let uid = Auth.auth().currentUser?.uid else { isLoading = false; return }
        Firestore.firestore()
            .collection("orders")
            .whereField("userId", isEqualTo: uid)
            .order(by: "createdAt", descending: true)
            .addSnapshotListener { snapshot, _ in
                isLoading = false
                guard let docs = snapshot?.documents else { return }
                orders = docs.compactMap { try? $0.data(as: Order.self) }
            }
    }
}
