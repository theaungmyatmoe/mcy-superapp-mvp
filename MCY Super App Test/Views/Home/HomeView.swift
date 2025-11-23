import SwiftUI

struct HomeView: View {
    @State private var posts = Post.mockData
    @State private var showCreatePost = false
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach($posts) { $post in
                            NavigationLink(destination: PostDetailView(post: $post)) {
                                FeedPostView(post: $post)
                            }
                            .buttonStyle(.plain)
                            Divider()
                        }
                    }
                }
                .refreshable {
                    // Mock refresh
                    try? await Task.sleep(nanoseconds: 1_000_000_000)
                }
                
                // Floating Action Button
                Button(action: {
                    showCreatePost = true
                }) {
                    Image(systemName: "plus")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                        .frame(width: 56, height: 56)
                        .background(Color.blue)
                        .clipShape(Circle())
                        .shadow(radius: 4, y: 2)
                }
                .padding()
            }
            .navigationTitle("Home")
            .sheet(isPresented: $showCreatePost) {
                CreatePostView()
            }
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: icon)
                    .foregroundStyle(color)
                Spacer()
            }
            
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
            
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(width: 160, height: 120)
        .background(Color(uiColor: .secondarySystemBackground))
        .cornerRadius(12)
    }
}

struct FeedItem: View {
    let index: Int
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Circle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 40)
                .overlay {
                    Text("U\(index)")
                        .font(.caption)
                        .fontWeight(.bold)
                }
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("User \(index)")
                        .fontWeight(.semibold)
                    Text("posted in")
                        .foregroundStyle(.secondary)
                    Text("Swift Developers")
                        .fontWeight(.medium)
                        .foregroundStyle(.blue)
                }
                .font(.subheadline)
                
                Text("Just finished the new module on SwiftUI animations! It's amazing how easy it is to create complex transitions.")
                    .font(.body)
                    .padding(.top, 2)
                
                HStack(spacing: 16) {
                    Label("12", systemImage: "heart")
                    Label("4", systemImage: "bubble.right")
                    Spacer()
                    Text("2h ago")
                }
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.top, 8)
            }
        }
        .padding()
        .background(Color(uiColor: .systemBackground))
        .overlay(
            Divider(), alignment: .bottom
        )
    }
}

#Preview {
    HomeView()
}
