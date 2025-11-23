import SwiftUI

struct BusinessDashboardView: View {
    @State private var viewModel: BusinessViewModel
    
    init(business: Business) {
        _viewModel = State(initialValue: BusinessViewModel(business: business))
    }
    
    @State private var selectedApp: MiniAppInstance?
    @State private var appToRename: MiniAppInstance?
    @State private var newName = ""
    @State private var isRenaming = false
    
    var body: some View {
        NavigationSplitView {
            List(selection: $selectedApp) {
                Section("Apps") {
                    ForEach($viewModel.business.installedApps) { $appInstance in
                        NavigationLink(value: appInstance) {
                            HStack {
                                Image(systemName: appInstance.type.icon)
                                    .foregroundStyle(.blue)
                                Text(appInstance.name)
                            }
                        }
                        .contextMenu {
                            Button(role: .destructive) {
                                viewModel.removeApp(appInstance)
                            } label: {
                                Label("Remove App", systemImage: "trash")
                            }
                            
                            Button {
                                appToRename = appInstance
                                newName = appInstance.name
                                isRenaming = true
                            } label: {
                                Label("Rename", systemImage: "pencil")
                            }
                        }
                    }
                }
                
                Section {
                    Button(action: {
                        viewModel.isAppStorePresented = true
                    }) {
                        Label("Add App", systemImage: "plus")
                    }
                }
            }
            .navigationTitle(viewModel.business.name)
            .listStyle(.sidebar)
        } detail: {
            if let app = selectedApp {
                // Find the binding for the selected app to pass to destinationView
                if let index = viewModel.business.installedApps.firstIndex(where: { $0.id == app.id }) {
                    destinationView(for: $viewModel.business.installedApps[index])
                } else {
                    ContentUnavailableView("App Not Found", systemImage: "exclamationmark.triangle")
                }
            } else {
                ContentUnavailableView("Select an App", systemImage: "square.grid.2x2")
            }
        }
        .sheet(isPresented: $viewModel.isAppStorePresented) {
            AppStoreView(viewModel: viewModel)
        }
        .alert("Rename App", isPresented: $isRenaming) {
            TextField("New Name", text: $newName)
            Button("Cancel", role: .cancel) { }
            Button("Save") {
                if let app = appToRename {
                    viewModel.renameApp(app, to: newName)
                }
            }
        }
        .onAppear {
            if selectedApp == nil {
                selectedApp = viewModel.business.installedApps.first
            }
        }
    }
    
    @ViewBuilder
    func destinationView(for instance: Binding<MiniAppInstance>) -> some View {
        switch instance.wrappedValue.type {
        case .courses:
            if instance.wrappedValue.courseData != nil {
                // Safely unwrap binding to courseData
                Binding(item: instance.courseData).map { $course in
                    CourseAppView(course: $course, instanceName: instance.wrappedValue.name)
                }
            } else {
                Text("Error: Missing Course Data")
            }
        case .chat:
            if instance.wrappedValue.chatData != nil {
                Binding(item: instance.chatData).map { $chatData in
                    ChatAppView(chatData: $chatData, instanceName: instance.wrappedValue.name)
                }
            } else {
                Text("Error: Missing Chat Data")
            }
        case .talent:
            if instance.wrappedValue.talentData != nil {
                Binding(item: instance.talentData).map { $talentData in
                    TalentAppView(talentData: $talentData, instanceName: instance.wrappedValue.name)
                }
            } else {
                Text("Error: Missing Talent Data")
            }
        default:
            Text("\(instance.wrappedValue.name) Feature Coming Soon")
        }
    }
}

extension Binding {
    init?(item: Binding<Value?>) {
        guard let value = item.wrappedValue else { return nil }
        self.init(get: { value }, set: { item.wrappedValue = $0 })
    }
}

struct AppStoreView: View {
    var viewModel: BusinessViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.availableApps, id: \.self) { app in
                    HStack {
                        Image(systemName: app.icon)
                            .font(.title2)
                            .frame(width: 40, height: 40)
                            .background(Color.blue.opacity(0.1))
                            .foregroundStyle(.blue)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                        
                        Text(app.title)
                            .font(.headline)
                        
                        Spacer()
                        
                        Button("Install") {
                            viewModel.installApp(app)
                            dismiss()
                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.small)
                    }
                    .padding(.vertical, 4)
                }
                
                if viewModel.availableApps.isEmpty {
                    Text("All available apps are installed.")
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("App Store")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    BusinessDashboardView(business: Business.mockData[0])
}
