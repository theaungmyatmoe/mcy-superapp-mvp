import Foundation

struct Transaction: Identifiable {
    let id = UUID()
    let title: String
    let date: Date
    let amount: Double
    let type: TransactionType
    let icon: String
    
    init(title: String, date: Date, amount: Double, type: TransactionType, icon: String) {
        self.title = title
        self.date = date
        self.amount = amount
        self.type = type
        self.icon = icon
    }
    
    enum TransactionType {
        case income
        case expense
    }
    
    var formattedAmount: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        let sign = type == .income ? "+" : "-"
        return "\(sign)\(formatter.string(from: NSNumber(value: amount)) ?? "$0.00")"
    }
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
}
