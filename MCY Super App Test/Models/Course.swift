import Foundation

struct Course: Identifiable, Hashable, Equatable {
    let id = UUID()
    var title: String
    var instructor: String
    var thumbnail: String
    var price: Double
    var rating: Double
    var modules: [Module]
    
    var formattedPrice: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        return formatter.string(from: NSNumber(value: price)) ?? "$\(price)"
    }
}

struct Module: Identifiable, Hashable, Equatable {
    let id = UUID()
    var title: String
    var lessons: [Lesson]
    var quiz: Quiz?
}

struct Quiz: Identifiable, Hashable, Equatable {
    let id = UUID()
    var title: String
    var questions: [Question]
}

struct Question: Identifiable, Hashable, Equatable {
    let id = UUID()
    var text: String
    var options: [String]
    var correctAnswerIndex: Int
}

struct Lesson: Identifiable, Hashable, Equatable {
    let id = UUID()
    var title: String
    var duration: String
    var isCompleted: Bool
}
