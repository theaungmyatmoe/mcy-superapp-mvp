import SwiftUI

struct BusinessListView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Your Businesses") {
                    ForEach(Business.mockData) { business in
                        NavigationLink(destination: BusinessDashboardView(business: business)) {
                            HStack(spacing: 12) {
                                Image(systemName: business.icon)
                                    .font(.title2)
                                    .frame(width: 40, height: 40)
                                    .background(Color.blue.opacity(0.1))
                                    .foregroundStyle(.blue)
                                    .clipShape(RoundedRectangle(cornerRadius: 8))
                                
                                VStack(alignment: .leading) {
                                    Text(business.name)
                                        .font(.headline)
                                    Text(business.description)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
                
                Section {
                    Button(action: {}) {
                        Label("Create New Business", systemImage: "plus.circle.fill")
                    }
                }
            }
            .navigationTitle("Businesses")
        }
    }
}

#Preview {
    BusinessListView()
}
