import SwiftUI

struct FeedPostView: View {
    @Binding var post: Post
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
            HStack(alignment: .top) {
                Image(systemName: post.authorImage)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 40, height: 40)
                    .clipShape(Circle())
                    .foregroundStyle(.blue)
                    .background(Circle().fill(Color.gray.opacity(0.1)))
                
                VStack(alignment: .leading, spacing: 2) {
                    HStack {
                        Text(post.authorName)
                            .fontWeight(.bold)
                        Text(post.authorHandle)
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text(post.timestamp.formatted(date: .omitted, time: .shortened))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    
                    Text(post.content)
                        .font(.body)
                        .padding(.top, 2)
                }
            }
            
            // Media
            if post.mediaType != .none, let mediaURL = post.mediaURL {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.secondary.opacity(0.1))
                    .frame(height: 200)
                    .overlay {
                        Image(systemName: mediaURL)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 64, height: 64)
                            .foregroundStyle(.secondary)
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            
            // Actions
            HStack(spacing: 40) {
                Button(action: {}) {
                    HStack(spacing: 4) {
                        Image(systemName: "bubble.right")
                        Text("\(post.comments)")
                    }
                }
                
                Button(action: {}) {
                    HStack(spacing: 4) {
                        Image(systemName: "arrow.2.squarepath")
                    }
                }
                
                Button(action: {
                    withAnimation {
                        post.isLiked.toggle()
                        post.likes += post.isLiked ? 1 : -1
                    }
                }) {
                    HStack(spacing: 4) {
                        Image(systemName: post.isLiked ? "heart.fill" : "heart")
                            .foregroundStyle(post.isLiked ? .red : .secondary)
                        Text("\(post.likes)")
                            .foregroundStyle(post.isLiked ? .red : .secondary)
                    }
                }
                
                Button(action: {}) {
                    Image(systemName: "square.and.arrow.up")
                }
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .padding(.top, 4)
        }
        .padding()
        .background(Color(uiColor: .systemBackground))
    }
}

#Preview {
    FeedPostView(post: .constant(Post.mockData[0]))
        .padding()
}
