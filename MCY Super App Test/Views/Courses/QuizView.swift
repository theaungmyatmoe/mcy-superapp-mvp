import SwiftUI

struct QuizView: View {
    let quiz: Quiz
    @State private var currentQuestionIndex = 0
    @State private var selectedOption: Int?
    @State private var score = 0
    @State private var showResult = false
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 24) {
            if showResult {
                VStack(spacing: 20) {
                    Image(systemName: score >= quiz.questions.count / 2 ? "trophy.fill" : "xmark.circle.fill")
                        .font(.system(size: 80))
                        .foregroundStyle(score >= quiz.questions.count / 2 ? .yellow : .red)
                    
                    Text(score >= quiz.questions.count / 2 ? "Congratulations!" : "Keep Trying!")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("You scored \(score) out of \(quiz.questions.count)")
                        .font(.title2)
                    
                    Button("Done") {
                        dismiss()
                    }
                    .buttonStyle(.borderedProminent)
                }
            } else {
                // Progress
                ProgressView(value: Double(currentQuestionIndex + 1), total: Double(quiz.questions.count))
                    .padding()
                
                // Question
                Text(quiz.questions[currentQuestionIndex].text)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .padding()
                
                // Options
                VStack(spacing: 16) {
                    ForEach(0..<quiz.questions[currentQuestionIndex].options.count, id: \.self) { index in
                        Button(action: {
                            selectedOption = index
                        }) {
                            HStack {
                                Text(quiz.questions[currentQuestionIndex].options[index])
                                    .foregroundStyle(.primary)
                                Spacer()
                                if selectedOption == index {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(.blue)
                                } else {
                                    Image(systemName: "circle")
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .padding()
                            .background(Color(uiColor: .secondarySystemBackground))
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(selectedOption == index ? Color.blue : Color.clear, lineWidth: 2)
                            )
                        }
                    }
                }
                .padding()
                
                Spacer()
                
                // Next Button
                Button(action: submitAnswer) {
                    Text(currentQuestionIndex == quiz.questions.count - 1 ? "Finish" : "Next")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(selectedOption == nil ? Color.gray : Color.blue)
                        .foregroundStyle(.white)
                        .cornerRadius(12)
                }
                .disabled(selectedOption == nil)
                .padding()
            }
        }
        .navigationTitle(quiz.title)
        .navigationBarTitleDisplayMode(.inline)
    }
    
    func submitAnswer() {
        if let selected = selectedOption {
            if selected == quiz.questions[currentQuestionIndex].correctAnswerIndex {
                score += 1
            }
            
            if currentQuestionIndex < quiz.questions.count - 1 {
                currentQuestionIndex += 1
                selectedOption = nil
            } else {
                showResult = true
            }
        }
    }
}

#Preview {
    QuizView(quiz: Quiz(title: "Swift Basics Quiz", questions: [
        Question(text: "What is the keyword to define a constant in Swift?", options: ["var", "let", "const", "final"], correctAnswerIndex: 1),
        Question(text: "Which framework is used for building UI in this app?", options: ["UIKit", "SwiftUI", "AppKit", "React Native"], correctAnswerIndex: 1)
    ]))
}
