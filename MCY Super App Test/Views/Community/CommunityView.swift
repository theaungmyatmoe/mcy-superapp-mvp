import SwiftUI

struct CommunityView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Your Communities") {
                    CommunityRow(name: "Swift Developers", members: "12.5k members", icon: "swift")
                    CommunityRow(name: "Indie Hackers", members: "5.2k members", icon: "laptopcomputer")
                    CommunityRow(name: "Design Systems", members: "8.9k members", icon: "paintbrush")
                }
                
                Section("Discover") {
                    CommunityRow(name: "Crypto Traders", members: "45k members", icon: "bitcoinsign.circle")
                    CommunityRow(name: "AI Enthusiasts", members: "22k members", icon: "brain")
                }
            }
            .navigationTitle("Community")
        }
    }
}

struct CommunityRow: View {
    let name: String
    let members: String
    let icon: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title2)
                .frame(width: 40, height: 40)
                .background(Color.blue.opacity(0.1))
                .foregroundStyle(.blue)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            
            VStack(alignment: .leading) {
                Text(name)
                    .font(.headline)
                Text(members)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            Button("Join") { }
                .buttonStyle(.bordered)
                .controlSize(.small)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    CommunityView()
}
