import Foundation

struct MiniAppInstance: Identifiable, Hashable {
    let id = UUID()
    let type: MiniAppType
    var name: String
    var courseData: Course? // Specific data for Course App
    var chatData: ChatData? // Specific data for Chat App
    var talentData: TalentData? // Specific data for Talent App
    
    init(type: MiniAppType, name: String, courseData: Course? = nil) {
        self.type = type
        self.name = name
        self.courseData = courseData
    }
    
    // Default factory for new instances
    static func create(type: MiniAppType) -> MiniAppInstance {
        switch type {
        case .courses:
            return MiniAppInstance(
                type: .courses,
                name: "New Course",
                courseData: Course(
                    title: "New Course",
                    instructor: "You",
                    thumbnail: "book.closed",
                    price: 0.0,
                    rating: 0.0,
                    modules: []
                )
            )
        case .chat:
            var instance = MiniAppInstance(type: .chat, name: "New Chat")
            instance.chatData = ChatData(channels: [
                Channel(name: "General", messages: [
                    Message(text: "Welcome to the chat!", senderId: "system", senderName: "System", timestamp: Date())
                ]),
                Channel(name: "Announcements", messages: [])
            ])
            return instance
        case .calendar:
            return MiniAppInstance(type: .calendar, name: "Calendar")
        case .talent:
            var instance = MiniAppInstance(type: .talent, name: "Find Talent")
            instance.talentData = TalentData(talents: Talent.mockData)
            return instance
        }
    }
}
