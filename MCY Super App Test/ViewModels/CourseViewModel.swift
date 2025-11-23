import Foundation

@Observable
class CourseViewModel {
    var courses: [Course] = []
    
    init() {
        loadMockData()
    }
    
    func loadMockData() {
        courses = [
            Course(
                title: "iOS 17 & Swift 5: The Complete iOS App Development Bootcamp",
                instructor: "Dr. Angela Yu",
                thumbnail: "swift-course",
                price: 199.99,
                rating: 4.8,
                modules: [
                    Module(title: "Section 1: Getting Started", lessons: [
                        Lesson(title: "Introduction to iOS", duration: "10:00", isCompleted: true),
                        Lesson(title: "Download Xcode", duration: "5:00", isCompleted: true)
                    ], quiz: Quiz(title: "Section 1 Quiz", questions: [
                        Question(text: "What is the IDE used for iOS development?", options: ["VS Code", "Android Studio", "Xcode", "Eclipse"], correctAnswerIndex: 2),
                        Question(text: "Which language is primarily used for modern iOS dev?", options: ["Java", "Kotlin", "Swift", "Objective-C"], correctAnswerIndex: 2)
                    ])),
                    Module(title: "Section 2: Swift Basics", lessons: [
                        Lesson(title: "Variables and Constants", duration: "15:00", isCompleted: false),
                        Lesson(title: "Data Types", duration: "12:00", isCompleted: false)
                    ], quiz: nil)
                ]
            ),
            Course(
                title: "The Complete 2024 Web Development Bootcamp",
                instructor: "Dr. Angela Yu",
                thumbnail: "web-course",
                price: 149.99,
                rating: 4.9,
                modules: []
            ),
            Course(
                title: "Machine Learning A-Z: AI, Python & R + ChatGPT",
                instructor: "Kirill Eremenko",
                thumbnail: "ml-course",
                price: 129.99,
                rating: 4.7,
                modules: []
            ),
            Course(
                title: "React - The Complete Guide 2024",
                instructor: "Maximilian Schwarzmüller",
                thumbnail: "react-course",
                price: 109.99,
                rating: 4.8,
                modules: []
            )
        ]
    }
}
