import Foundation
import SwiftUI

@Observable
class BusinessViewModel {
    var business: Business
    var isAppStorePresented = false
    
    init(business: Business) {
        self.business = business
    }
    
    func installApp(_ appType: MiniAppType) {
        let newInstance = MiniAppInstance.create(type: appType)
        business.installedApps.append(newInstance)
    }
    
    func removeApp(_ app: MiniAppInstance) {
        if let index = business.installedApps.firstIndex(of: app) {
            business.installedApps.remove(at: index)
        }
    }
    
    func renameApp(_ app: MiniAppInstance, to newName: String) {
        if let index = business.installedApps.firstIndex(of: app) {
            business.installedApps[index].name = newName
        }
    }
    
    var availableApps: [MiniAppType] {
        MiniAppType.allCases // All apps are always available to install multiple times
    }
}
