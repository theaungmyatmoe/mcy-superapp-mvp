import SwiftUI

struct CourseAppView: View {
    @Binding var course: Course
    let instanceName: String
    @State private var isEditing = false
    
    var body: some View {
        CourseDetailView(course: course)
            .navigationTitle(instanceName)
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: { isEditing = true }) {
                        Text("Edit")
                    }
                }
            }
            .sheet(isPresented: $isEditing) {
                EditCourseView(course: $course)
            }
    }
}

struct EditCourseView: View {
    @Binding var course: Course
    @Environment(\.dismiss) private var dismiss
    @State private var newModuleTitle = ""
    @State private var isAddingModule = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Course Details") {
                    TextField("Title", text: $course.title)
                    TextField("Instructor", text: $course.instructor)
                }
                
                Section("Content") {
                    ForEach($course.modules) { $module in
                        NavigationLink(destination: EditModuleView(module: $module)) {
                            Text(module.title)
                        }
                    }
                    .onDelete { indexSet in
                        course.modules.remove(atOffsets: indexSet)
                    }
                    
                    Button("Add Module") {
                        isAddingModule = true
                    }
                }
            }
            .navigationTitle("Edit Course")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
            .alert("New Module", isPresented: $isAddingModule) {
                TextField("Module Title", text: $newModuleTitle)
                Button("Cancel", role: .cancel) { }
                Button("Add") {
                    if !newModuleTitle.isEmpty {
                        let newModule = Module(title: newModuleTitle, lessons: [])
                        course.modules.append(newModule)
                        newModuleTitle = ""
                    }
                }
            }
        }
    }
}

struct EditModuleView: View {
    @Binding var module: Module
    @State private var newLessonTitle = ""
    @State private var isAddingLesson = false
    
    var body: some View {
        Form {
            Section("Module Info") {
                TextField("Title", text: $module.title)
            }
            
            Section("Lessons") {
                ForEach($module.lessons) { $lesson in
                    TextField("Lesson Title", text: $lesson.title)
                }
                .onDelete { indexSet in
                    module.lessons.remove(atOffsets: indexSet)
                }
                
                Button("Add Lesson") {
                    isAddingLesson = true
                }
            }
            
            Section("Quiz") {
                if module.quiz != nil {
                    // Safely unwrap binding to quiz
                    Binding(item: $module.quiz).map { $quiz in
                        NavigationLink(destination: QuizEditorView(quiz: $quiz)) {
                            Text("Edit Quiz")
                        }
                    }
                    
                    Button("Remove Quiz", role: .destructive) {
                        module.quiz = nil
                    }
                } else {
                    Button("Add Quiz") {
                        module.quiz = Quiz(title: "\(module.title) Quiz", questions: [])
                    }
                }
            }
        }
        .navigationTitle("Edit Module")
        .alert("New Lesson", isPresented: $isAddingLesson) {
            TextField("Lesson Title", text: $newLessonTitle)
            Button("Cancel", role: .cancel) { }
            Button("Add") {
                if !newLessonTitle.isEmpty {
                    let newLesson = Lesson(title: newLessonTitle, duration: "00:00", isCompleted: false)
                    module.lessons.append(newLesson)
                    newLessonTitle = ""
                }
            }
        }
    }
}
