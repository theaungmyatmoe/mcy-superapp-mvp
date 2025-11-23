import SwiftUI

struct CourseDetailView: View {
    let course: Course
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Hero Section
                VStack(alignment: .leading, spacing: 16) {
                    Rectangle()
                        .fill(Color.black)
                        .aspectRatio(16/9, contentMode: .fit)
                        .overlay {
                            Image(systemName: "play.circle.fill")
                                .font(.system(size: 64))
                                .foregroundStyle(.white)
                        }
                        .cornerRadius(12)
                    
                    Text(course.title)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text(course.instructor)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                    
                    HStack {
                        Text(course.formattedPrice)
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Spacer()
                        
                        Button(action: {}) {
                            Text("Buy Now")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .cornerRadius(10)
                        }
                        .frame(width: 200)
                    }
                }
                .padding()
                
                // Curriculum
                VStack(alignment: .leading, spacing: 16) {
                    Text("Curriculum")
                        .font(.title2)
                        .fontWeight(.bold)
                        .padding(.horizontal)
                    
                    ForEach(course.modules) { module in
                        DisclosureGroup(module.title) {
                            VStack(alignment: .leading, spacing: 0) {
                                ForEach(module.lessons) { lesson in
                                    NavigationLink(destination: LessonView(lesson: lesson)) {
                                        HStack {
                                            Image(systemName: lesson.isCompleted ? "checkmark.circle.fill" : "circle")
                                                .foregroundStyle(lesson.isCompleted ? .green : .secondary)
                                            
                                            Text(lesson.title)
                                                .foregroundStyle(.primary)
                                            
                                            Spacer()
                                            
                                            Text(lesson.duration)
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                            
                                            if !lesson.isCompleted {
                                                Image(systemName: "lock.fill")
                                                    .font(.caption)
                                                    .foregroundStyle(.secondary)
                                            }
                                        }
                                        .padding(.vertical, 12)
                                        .padding(.horizontal)
                                        .contentShape(Rectangle())
                                    }
                                    .buttonStyle(.plain)
                                    
                                    Divider()
                                }
                                
                                if let quiz = module.quiz {
                                    NavigationLink(destination: QuizView(quiz: quiz)) {
                                        HStack {
                                            Image(systemName: "pencil.and.outline")
                                                .foregroundStyle(.purple)
                                            
                                            Text(quiz.title)
                                                .foregroundStyle(.primary)
                                            
                                            Spacer()
                                            
                                            Text("\(quiz.questions.count) Questions")
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                        .padding(.vertical, 12)
                                        .padding(.horizontal)
                                        .contentShape(Rectangle())
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                        .padding()
                        .background(Color(uiColor: .secondarySystemBackground))
                        .cornerRadius(12)
                        .padding(.horizontal)
                    }
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    CourseDetailView(course: CourseViewModel().courses[0])
}
