import SwiftUI

struct PostDetailView: View {
    @Binding var post: Post
    @State private var newCommentText = ""
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    // Post Content
                    FeedPostView(post: $post)
                        .padding(.bottom, 8)
                    
                    Divider()
                    
                    // Comments Section
                    if post.commentList.isEmpty {
                        VStack(spacing: 12) {
                            Image(systemName: "bubble.left.and.bubble.right")
                                .font(.largeTitle)
                                .foregroundStyle(.secondary)
                            Text("No comments yet")
                                .font(.headline)
                                .foregroundStyle(.secondary)
                            Text("Be the first to comment!")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 40)
                    } else {
                        LazyVStack(alignment: .leading, spacing: 0) {
                            ForEach(post.commentList) { comment in
                                CommentRow(comment: comment)
                                Divider()
                                    .padding(.leading, 60)
                            }
                        }
                    }
                }
            }
            
            // Comment Input
            VStack(spacing: 0) {
                Divider()
                HStack(alignment: .bottom, spacing: 12) {
                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .frame(width: 32, height: 32)
                        .foregroundStyle(.gray)
                    
                    TextField("Add a comment...", text: $newCommentText, axis: .vertical)
                        .padding(10)
                        .background(Color(uiColor: .secondarySystemBackground))
                        .cornerRadius(20)
                        .lineLimit(1...5)
                    
                    if !newCommentText.isEmpty {
                        Button(action: addComment) {
                            Image(systemName: "arrow.up.circle.fill")
                                .font(.title2)
                                .foregroundStyle(.blue)
                        }
                    }
                }
                .padding()
                .background(Color(uiColor: .systemBackground))
            }
        }
        .navigationTitle("Post")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    func addComment() {
        guard !newCommentText.isEmpty else { return }
        
        let newComment = Comment(
            authorName: "You",
            authorHandle: "@you",
            content: newCommentText,
            timestamp: Date()
        )
        
        withAnimation {
            post.commentList.append(newComment)
            post.comments += 1
            newCommentText = ""
        }
    }
}

struct CommentRow: View {
    let comment: Comment
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: 36, height: 36)
                .foregroundStyle(.gray)
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(comment.authorName)
                        .fontWeight(.semibold)
                        .font(.subheadline)
                    
                    Text(comment.authorHandle)
                        .foregroundStyle(.secondary)
                        .font(.caption)
                    
                    Spacer()
                    
                    Text(comment.timestamp.formatted(date: .omitted, time: .shortened))
                        .foregroundStyle(.secondary)
                        .font(.caption2)
                }
                
                Text(comment.content)
                    .font(.body)
            }
        }
        .padding()
    }
}

#Preview {
    NavigationStack {
        PostDetailView(post: .constant(Post.mockData[0]))
    }
}
