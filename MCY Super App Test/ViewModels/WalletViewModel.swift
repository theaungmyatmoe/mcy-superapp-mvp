import Foundation
import SwiftUI

@Observable
class WalletViewModel {
    var balance: Double = 12500.50
    var transactions: [Transaction] = []
    
    init() {
        loadMockData()
    }
    
    func loadMockData() {
        transactions = [
            Transaction(title: "Course Purchase: Swift UI Masterclass", date: Date().addingTimeInterval(-3600), amount: 49.99, type: .expense, icon: "book.fill"),
            Transaction(title: "Top Up", date: Date().addingTimeInterval(-86400), amount: 500.00, type: .income, icon: "plus.circle.fill"),
            Transaction(title: "Coffee Shop", date: Date().addingTimeInterval(-172800), amount: 5.50, type: .expense, icon: "cup.and.saucer.fill"),
            Transaction(title: "Freelance Payment", date: Date().addingTimeInterval(-259200), amount: 1200.00, type: .income, icon: "briefcase.fill"),
            Transaction(title: "Subscription: Netflix", date: Date().addingTimeInterval(-604800), amount: 15.00, type: .expense, icon: "play.tv.fill")
        ]
    }
    
    var formattedBalance: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        return formatter.string(from: NSNumber(value: balance)) ?? "$0.00"
    }
    
    func send(amount: Double, to recipient: String) {
        if balance >= amount {
            balance -= amount
            let transaction = Transaction(
                title: "Sent to \(recipient)",
                date: Date(),
                amount: amount,
                type: .expense,
                icon: "paperplane.fill"
            )
            transactions.insert(transaction, at: 0)
        }
    }
    
    func topUp(amount: Double) {
        balance += amount
        let transaction = Transaction(
            title: "Top Up",
            date: Date(),
            amount: amount,
            type: .income,
            icon: "plus.circle.fill"
        )
        transactions.insert(transaction, at: 0)
    }
    
    func redeem(code: String) -> Bool {
        // Mock validation
        let validCodes = ["PROMO10": 10.0, "WELCOME5": 5.0]
        if let amount = validCodes[code] {
            topUp(amount: amount)
            return true
        }
        return false
    }
}
