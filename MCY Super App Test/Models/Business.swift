import Foundation

struct Business: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let icon: String
    let description: String
    var installedApps: [MiniAppInstance]
    
    static let mockData: [Business] = [
        Business(
            name: "Tech Startups Inc",
            icon: "building.2.fill",
            description: "A community for tech founders",
            installedApps: [
                MiniAppInstance(
                    type: .courses,
                    name: "Swift Masterclass",
                    courseData: CourseViewModel().courses[0]
                )
            ]
        ),
        Business(name: "Design Studio", icon: "paintbrush.fill", description: "Creative minds united", installedApps: []),
        Business(name: "Crypto Hub", icon: "bitcoinsign.circle.fill", description: "Everything Web3", installedApps: [])
    ]
}

enum MiniAppType: String, CaseIterable, Codable {
    case courses
    case chat
    case calendar
    case talent
    
    var title: String {
        switch self {
        case .courses: return "Courses"
        case .chat: return "Chat"
        case .calendar: return "Calendar"
        case .talent: return "Find Talent"
        }
    }
    
    var icon: String {
        switch self {
        case .courses: return "book.fill"
        case .chat: return "message.fill"
        case .calendar: return "calendar"
        case .talent: return "person.text.rectangle.fill"
        }
    }
}
