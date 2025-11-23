import Foundation

struct ChatData: Identifiable, Hashable, Codable {
    var id = UUID()
    var channels: [Channel]
}

struct Channel: Identifiable, Hashable, Codable {
    var id = UUID()
    var name: String
    var messages: [Message]
}

struct Message: Identifiable, Hashable, Codable {
    var id = UUID()
    var text: String
    var senderId: String
    var senderName: String
    var timestamp: Date
}
