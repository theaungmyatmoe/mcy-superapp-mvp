import SwiftUI

struct CreatePostView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var postText = ""
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack(alignment: .top) {
                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .frame(width: 40, height: 40)
                        .foregroundStyle(.gray)
                    
                    TextField("What's happening?", text: $postText, axis: .vertical)
                        .font(.title3)
                        .padding(.horizontal, 8)
                }
                .padding()
                
                Spacer()
                
                // Toolbar above keyboard
                VStack(spacing: 0) {
                    Divider()
                    HStack(spacing: 20) {
                        Button(action: {}) {
                            Image(systemName: "photo")
                                .foregroundStyle(.blue)
                        }
                        Button(action: {}) {
                            Image(systemName: "video")
                                .foregroundStyle(.blue)
                        }
                        Button(action: {}) {
                            Image(systemName: "chart.bar")
                                .foregroundStyle(.blue)
                        }
                        Button(action: {}) {
                            Image(systemName: "location")
                                .foregroundStyle(.blue)
                        }
                        Spacer()
                    }
                    .padding()
                }
            }
            .navigationTitle("New Post")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .primaryAction) {
                    Button("Post") {
                        // Mock post creation
                        dismiss()
                    }
                    .disabled(postText.isEmpty)
                    .fontWeight(.bold)
                    .buttonStyle(.borderedProminent)
                    .clipShape(Capsule())
                }
            }
        }
    }
}

#Preview {
    CreatePostView()
}
