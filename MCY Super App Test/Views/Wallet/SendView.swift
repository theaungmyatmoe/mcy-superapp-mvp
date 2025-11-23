import SwiftUI

struct SendView: View {
    var viewModel: WalletViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var recipient = ""
    @State private var amount = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Recipient") {
                    TextField("Username or ID", text: $recipient)
                }
                
                Section("Amount") {
                    TextField("0.00", text: $amount)
                        .keyboardType(.decimalPad)
                }
                
                if let amountValue = Double(amount), amountValue > viewModel.balance {
                    Section {
                        Text("Insufficient Balance")
                            .foregroundStyle(.red)
                    }
                }
                
                Button("Send") {
                    if let amountValue = Double(amount) {
                        viewModel.send(amount: amountValue, to: recipient)
                        dismiss()
                    }
                }
                .disabled(recipient.isEmpty || amount.isEmpty || (Double(amount) ?? 0) > viewModel.balance)
            }
            .navigationTitle("Send Money")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}
