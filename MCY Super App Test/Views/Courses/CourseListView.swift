import SwiftUI

struct CourseListView: View {
    @State private var viewModel = CourseViewModel()
    
    let columns = [
        GridItem(.adaptive(minimum: 300), spacing: 20)
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(viewModel.courses) { course in
                        NavigationLink(destination: CourseDetailView(course: course)) {
                            CourseCard(course: course)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .navigationTitle("Courses")
        }
    }
}

struct CourseCard: View {
    let course: Course
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Placeholder for Thumbnail
            Rectangle()
                .fill(Color.gray.opacity(0.3))
                .aspectRatio(16/9, contentMode: .fit)
                .overlay {
                    Image(systemName: "book.closed")
                        .font(.largeTitle)
                        .foregroundStyle(.secondary)
                }
                .cornerRadius(8)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(course.title)
                    .font(.headline)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                
                Text(course.instructor)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                HStack(spacing: 4) {
                    Text(String(format: "%.1f", course.rating))
                        .fontWeight(.bold)
                        .foregroundStyle(.orange)
                    
                    ForEach(0..<5) { index in
                        Image(systemName: index < Int(course.rating) ? "star.fill" : "star")
                            .font(.caption)
                            .foregroundStyle(.orange)
                    }
                    
                    Text("(1,234)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                Text(course.formattedPrice)
                    .font(.title3)
                    .fontWeight(.bold)
                    .padding(.top, 4)
            }
        }
        .padding()
        .background(Color(uiColor: .secondarySystemBackground))
        .cornerRadius(12)
    }
}

#Preview {
    CourseListView()
}
