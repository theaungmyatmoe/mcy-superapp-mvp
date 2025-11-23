import SwiftUI

struct MainView: View {
    @State private var selectedTab: AppTab? = .home
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    enum AppTab: String, CaseIterable, Identifiable {
        case home, courses, wallet, business
        
        var id: String { self.rawValue }
        
        var title: String {
            switch self {
            case .home: return "Home"
            case .courses: return "Courses"
            case .wallet: return "Wallet"
            case .business: return "Business"
            }
        }
        
        var icon: String {
            switch self {
            case .home: return "house.fill"
            case .courses: return "book.fill"
            case .wallet: return "creditcard.fill"
            case .business: return "building.2.fill"
            }
        }
    }
    
    var body: some View {
        if horizontalSizeClass == .compact {
            // Tab View for iPhone
            TabView(selection: Binding(get: { selectedTab ?? .home }, set: { selectedTab = $0 })) {
                HomeView()
                    .tabItem {
                        Label(AppTab.home.title, systemImage: AppTab.home.icon)
                    }
                    .tag(AppTab.home)
                
                CourseListView()
                    .tabItem {
                        Label(AppTab.courses.title, systemImage: AppTab.courses.icon)
                    }
                    .tag(AppTab.courses)
                
                WalletView()
                    .tabItem {
                        Label(AppTab.wallet.title, systemImage: AppTab.wallet.icon)
                    }
                    .tag(AppTab.wallet)
                
                BusinessContainerView()
                    .tabItem {
                        Label(AppTab.business.title, systemImage: AppTab.business.icon)
                    }
                    .tag(AppTab.business)
            }
        } else {
            // Sidebar for iPad / Mac
            NavigationSplitView {
                List(selection: $selectedTab) {
                    ForEach(AppTab.allCases) { tab in
                        NavigationLink(value: tab) {
                            Label(tab.title, systemImage: tab.icon)
                        }
                    }
                }
                .navigationTitle("Super App")
            } detail: {
                if let selectedTab {
                    switch selectedTab {
                    case .home: HomeView()
                    case .courses: CourseListView()
                    case .wallet: WalletView()
                    case .business: BusinessContainerView()
                    }
                } else {
                    Text("Select a tab")
                }
            }
        }
    }
}

#Preview {
    MainView()
}
