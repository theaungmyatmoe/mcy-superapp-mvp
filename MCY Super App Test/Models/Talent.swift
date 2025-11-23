import Foundation

struct Talent: Identifiable, Hashable, Codable {
    var id = UUID()
    var name: String
    var title: String
    var bio: String
    var skills: [String]
    var experience: String
    var hourlyRate: Double
    var currentBid: Bid?
    var imageName: String // System image for mock
    
    static let mockData: [Talent] = [
        Talent(
            name: "Alice Smith",
            title: "Senior iOS Developer",
            bio: "Experienced iOS developer with a passion for SwiftUI and clean architecture. 5+ years of experience building scalable apps.",
            skills: ["Swift", "SwiftUI", "Combine", "Core Data"],
            experience: "5 Years",
            hourlyRate: 80.0,
            currentBid: Bid(amount: 85.0, companyName: "Tech Corp"),
            imageName: "person.crop.circle"
        ),
        Talent(
            name: "Bob Jones",
            title: "UI/UX Designer",
            bio: "Creative designer focused on user-centric interfaces and seamless experiences. Expert in Figma and prototyping.",
            skills: ["Figma", "Sketch", "Prototyping", "User Research"],
            experience: "4 Years",
            hourlyRate: 65.0,
            currentBid: nil,
            imageName: "person.crop.circle.fill"
        ),
        Talent(
            name: "Charlie Brown",
            title: "Backend Engineer",
            bio: "Robust backend solutions with Node.js and Python. scalable APIs and database management.",
            skills: ["Node.js", "Python", "AWS", "PostgreSQL"],
            experience: "6 Years",
            hourlyRate: 90.0,
            currentBid: Bid(amount: 95.0, companyName: "Startup Inc"),
            imageName: "person.circle"
        )
    ]
}

struct Bid: Identifiable, Hashable, Codable {
    var id = UUID()
    var amount: Double
    var companyName: String
    var timestamp: Date = Date()
}

struct TalentData: Identifiable, Hashable, Codable {
    var id = UUID()
    var talents: [Talent]
}
