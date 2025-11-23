import SwiftUI

struct TopUpView: View {
    var viewModel: WalletViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var redeemCode = ""
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    var body: some View {
        NavigationStack {
            List {
                Section("Redeem Code") {
                    HStack {
                        TextField("Enter Code (e.g. PROMO10)", text: $redeemCode)
                        Button("Redeem") {
                            if viewModel.redeem(code: redeemCode) {
                                alertMessage = "Successfully redeemed!"
                                redeemCode = ""
                            } else {
                                alertMessage = "Invalid code."
                            }
                            showAlert = true
                        }
                        .disabled(redeemCode.isEmpty)
                    }
                }
                
                Section("Add Funds") {
                    Button("Add $5.00") {
                        viewModel.topUp(amount: 5.0)
                        alertMessage = "Added $5.00"
                        showAlert = true
                    }
                    Button("Add $10.00") {
                        viewModel.topUp(amount: 10.0)
                        alertMessage = "Added $10.00"
                        showAlert = true
                    }
                    Button("Add $20.00") {
                        viewModel.topUp(amount: 20.0)
                        alertMessage = "Added $20.00"
                        showAlert = true
                    }
                }
            }
            .navigationTitle("Top Up")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
            .alert("Top Up", isPresented: $showAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(alertMessage)
            }
        }
    }
}
