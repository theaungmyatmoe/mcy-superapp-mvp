import SwiftUI

struct LessonView: View {
    let lesson: Lesson
    
    var body: some View {
        VStack {
            Rectangle()
                .fill(Color.black)
                .aspectRatio(16/9, contentMode: .fit)
                .overlay {
                    VStack {
                        Image(systemName: "play.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                        Text("Video Player Placeholder")
                            .foregroundStyle(.white)
                            .padding(.top)
                    }
                }
            
            VStack(alignment: .leading, spacing: 16) {
                Text(lesson.title)
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text("Description for \(lesson.title). This is where the lesson content would go.")
                    .foregroundStyle(.secondary)
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle(lesson.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    LessonView(lesson: Lesson(title: "Sample Lesson", duration: "10:00", isCompleted: false))
}
