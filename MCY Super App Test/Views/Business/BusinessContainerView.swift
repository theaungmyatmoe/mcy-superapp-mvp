import SwiftUI

struct BusinessContainerView: View {
    @State private var selectedBusiness: Business?
    @State private var businesses = Business.mockData
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    var body: some View {
        if horizontalSizeClass == .compact {
            // Mobile Layout: Rail + Content
            HStack(spacing: 0) {
                BusinessRailView(
                    selectedBusiness: $selectedBusiness,
                    businesses: businesses,
                    onAddBusiness: {
                        // Add business logic
                    }
                )
                
                Divider()
                
                if let business = selectedBusiness {
                    BusinessDashboardView(business: business)
                        .id(business.id) // Force refresh when switching
                } else {
                    ContentUnavailableView("Select a Business", systemImage: "building.2")
                }
            }
            .onAppear {
                if selectedBusiness == nil {
                    selectedBusiness = businesses.first
                }
            }
        } else {
            // Desktop/iPad Layout: Sidebar
            NavigationSplitView {
                List(businesses, selection: $selectedBusiness) { business in
                    NavigationLink(value: business) {
                        HStack {
                            Image(systemName: business.icon)
                                .foregroundStyle(.blue)
                            Text(business.name)
                        }
                    }
                }
                .navigationTitle("Businesses")
            } detail: {
                if let business = selectedBusiness {
                    BusinessDashboardView(business: business)
                } else {
                    ContentUnavailableView("Select a Business", systemImage: "building.2")
                }
            }
            .onAppear {
                if selectedBusiness == nil {
                    selectedBusiness = businesses.first
                }
            }
        }
    }
}

#Preview {
    BusinessContainerView()
}
