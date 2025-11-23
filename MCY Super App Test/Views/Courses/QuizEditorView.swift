import SwiftUI

struct QuizEditorView: View {
    @Binding var quiz: Quiz
    @State private var newQuestionText = ""
    @State private var isAddingQuestion = false
    
    var body: some View {
        Form {
            Section("Quiz Details") {
                TextField("Title", text: $quiz.title)
            }
            
            Section("Questions") {
                ForEach($quiz.questions) { $question in
                    NavigationLink(destination: QuestionEditorView(question: $question)) {
                        Text(question.text)
                    }
                }
                .onDelete { indexSet in
                    quiz.questions.remove(atOffsets: indexSet)
                }
                
                Button("Add Question") {
                    isAddingQuestion = true
                }
            }
        }
        .navigationTitle("Edit Quiz")
        .alert("New Question", isPresented: $isAddingQuestion) {
            TextField("Question Text", text: $newQuestionText)
            Button("Cancel", role: .cancel) { }
            Button("Add") {
                if !newQuestionText.isEmpty {
                    let newQuestion = Question(text: newQuestionText, options: ["Option 1", "Option 2"], correctAnswerIndex: 0)
                    quiz.questions.append(newQuestion)
                    newQuestionText = ""
                }
            }
        }
    }
}

struct QuestionEditorView: View {
    @Binding var question: Question
    @State private var newOptionText = ""
    @State private var isAddingOption = false
    
    var body: some View {
        Form {
            Section("Question") {
                TextField("Text", text: $question.text)
            }
            
            Section("Options") {
                ForEach(0..<question.options.count, id: \.self) { index in
                    HStack {
                        TextField("Option \(index + 1)", text: $question.options[index])
                        Spacer()
                        if index == question.correctAnswerIndex {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.green)
                        } else {
                            Button(action: {
                                question.correctAnswerIndex = index
                            }) {
                                Image(systemName: "circle")
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
                .onDelete { indexSet in
                    question.options.remove(atOffsets: indexSet)
                    // Adjust correct answer index if needed
                    if question.correctAnswerIndex >= question.options.count {
                        question.correctAnswerIndex = max(0, question.options.count - 1)
                    }
                }
                
                Button("Add Option") {
                    isAddingOption = true
                }
            }
        }
        .navigationTitle("Edit Question")
        .alert("New Option", isPresented: $isAddingOption) {
            TextField("Option Text", text: $newOptionText)
            Button("Cancel", role: .cancel) { }
            Button("Add") {
                if !newOptionText.isEmpty {
                    question.options.append(newOptionText)
                    newOptionText = ""
                }
            }
        }
    }
}
