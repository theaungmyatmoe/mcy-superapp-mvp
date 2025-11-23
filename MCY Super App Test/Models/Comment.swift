import Foundation

struct Comment: Identifiable, Hashable, Codable {
    var id = UUID()
    var authorName: String
    var authorHandle: String
    var content: String
    var timestamp: Date
    
    static let mockData: [Comment] = [
        Comment(authorName: "Alice Smith", authorHandle: "@alice", content: "Great post! Thanks for sharing.", timestamp: Date().addingTimeInterval(-1800)),
        Comment(authorName: "Bob Jones", authorHandle: "@bob", content: "I agree, this is very useful.", timestamp: Date().addingTimeInterval(-900))
    ]
}
