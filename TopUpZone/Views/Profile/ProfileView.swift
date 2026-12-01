import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @AppStorage("isDarkMode") private var isDarkMode: Bool = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Account") {
                    LabeledContent("Email", value: authVM.userSession?.email ?? "—")
                    LabeledContent("Wallet Balance", value: "$\(String(format: "%.2f", authVM.walletBalance))")
                }

                Section("Appearance") {
                    Toggle("Dark Mode", isOn: $isDarkMode)
                }

                Section {
                    Button(role: .destructive) {
                        authVM.signOut()
                    } label: {
                        Text("Log Out")
                    }
                }
            }
            .navigationTitle("Profile")
            .onAppear {
                Task { await authVM.fetchWallet() }
            }
        }
    }
}
