import SwiftUI

struct WalletView: View {
    @State private var viewModel = WalletViewModel()
    
    @State private var showSend = false
    @State private var showReceive = false
    @State private var showTopUp = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Balance Card
                    VStack(spacing: 8) {
                        Text("Total Balance")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        
                        Text(viewModel.formattedBalance)
                            .font(.system(size: 40, weight: .bold))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 40)
                    .background(Color(uiColor: .secondarySystemBackground))
                    .cornerRadius(20)
                    .padding(.horizontal)
                    
                    // Quick Actions
                    HStack(spacing: 20) {
                        ActionButton(icon: "arrow.up.right", title: "Send") {
                            showSend = true
                        }
                        ActionButton(icon: "arrow.down.left", title: "Receive") {
                            showReceive = true
                        }
                        ActionButton(icon: "plus", title: "Top Up") {
                            showTopUp = true
                        }
                    }
                    .padding(.horizontal)
                    
                    // Transactions
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Recent Transactions")
                            .font(.title2)
                            .fontWeight(.bold)
                            .padding(.horizontal)
                        
                        if viewModel.transactions.isEmpty {
                            Text("No transactions yet")
                                .foregroundStyle(.secondary)
                                .padding(.horizontal)
                        } else {
                            ForEach(viewModel.transactions) { transaction in
                                HStack {
                                    Image(systemName: transaction.icon)
                                        .frame(width: 30)
                                        .foregroundStyle(transaction.type == .income ? .green : .red)
                                    
                                    VStack(alignment: .leading) {
                                        Text(transaction.title)
                                            .font(.headline)
                                        Text(transaction.formattedDate)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                    
                                    Spacer()
                                    
                                    Text(transaction.formattedAmount)
                                        .fontWeight(.bold)
                                        .foregroundStyle(transaction.type == .income ? .green : .primary)
                                }
                                .padding(.horizontal)
                            }
                        }
                            Divider()
                                .padding(.leading, 76)
                        }
                    }
                }
            }
            .navigationTitle("Wallet")
            .sheet(isPresented: $showSend) {
                SendView(viewModel: viewModel)
            }
            .sheet(isPresented: $showReceive) {
                ReceiveView()
            }
            .sheet(isPresented: $showTopUp) {
                TopUpView(viewModel: viewModel)
            }
    }
}

struct ActionButton: View {
    let icon: String
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.title2)
                    .frame(width: 56, height: 56)
                    .background(Color.blue.opacity(0.1))
                    .foregroundStyle(.blue)
                    .clipShape(Circle())
                
                Text(title)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(.primary)
            }
            .frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    WalletView()
}
