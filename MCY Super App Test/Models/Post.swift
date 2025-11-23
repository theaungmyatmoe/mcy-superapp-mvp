import Foundation

enum MediaType: String, Codable {
    case none
    case image
    case video
}

struct Post: Identifiable, Hashable, Codable {
    var id = UUID()
    var authorName: String
    var authorHandle: String
    var authorImage: String // System image name for mock
    var content: String
    var mediaType: MediaType
    var mediaURL: String? // URL or asset name
    var likes: Int
    var comments: Int
    var timestamp: Date
    var commentList: [Comment] = []
    var isLiked: Bool = false
    
    static let mockData: [Post] = [
        Post(
            authorName: "Swift UI",
            authorHandle: "@swiftui",
            authorImage: "swift",
            content: "Just released a new tutorial on NavigationSplitView! Check it out. 🚀 #swiftui #iosdev",
            mediaType: .image,
            mediaURL: "photo.fill", // Placeholder
            likes: 120,
            comments: 2,
            timestamp: Date().addingTimeInterval(-3600),
            commentList: Comment.mockData
        ),
        Post(
            authorName: "John Doe",
            authorHandle: "@johndoe",
            authorImage: "person.circle.fill",
            content: "Working on a new Super App project. It's going to be huge! 💻",
            mediaType: .none,
            mediaURL: nil,
            likes: 85,
            comments: 0,
            timestamp: Date().addingTimeInterval(-7200)
        ),
        Post(
            authorName: "Tech News",
            authorHandle: "@technews",
            authorImage: "newspaper.fill",
            content: "Breaking: New iPhone 16 Pro features leaked. What do you think?",
            mediaType: .video,
            mediaURL: "play.rectangle.fill", // Placeholder
            likes: 340,
            comments: 0,
            timestamp: Date().addingTimeInterval(-10800)
        )
    ]
}
