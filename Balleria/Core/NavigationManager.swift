import SwiftUI
import Combine

// MARK: - App Destinations
enum AppDestination: Hashable {
    case deviceDetail(Device)
    case reportIssue(Device)
    case deviceList
    case maintenanceHistory
    case reportSuspiciousActivity
    case profile
    case editProfile
    case changePassword
    case contactUs
    case faq
}

// MARK: - Navigation Manager
class NavigationManager: ObservableObject {
    static let shared = NavigationManager()
    
    @Published var path = NavigationPath()
    
    private init() {}
    
    func navigate(to destination: AppDestination) {
        path.append(destination)
    }
    
    func goBack() {
        if !path.isEmpty {
            path.removeLast()
        }
    }
    
    func popToRoot() {
        path = NavigationPath()
    }
}

// MARK: - Navigation Coordinator View
struct NavigationCoordinatorView<Content: View>: View {
    @StateObject private var navigationManager = NavigationManager.shared
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        NavigationStack(path: $navigationManager.path) {
            content
                .navigationDestination(for: AppDestination.self) { destination in
                    switch destination {
                    case .deviceDetail(let device):
                        DeviceDetailView(device: device)
                    case .reportIssue(let device):
                        ReportIssueView(device: device)
                    case .deviceList:
                        DeviceListView()
                    case .maintenanceHistory:
                        MaintenanceHistoryView()
                    case .reportSuspiciousActivity:
                        ReportSuspiciousActivityView()
                    case .profile:
                        ProfileView()
                    case .editProfile:
                        EditProfileView()
                    case .changePassword:
                        ChangePasswordView()
                    case .contactUs:
                        ContactUsView()
                    case .faq:
                        FAQView()
                    }
                }
        }
        .environmentObject(navigationManager)
    }
}

// MARK: - Device Hashable Extension
extension Device: Hashable {
    static func == (lhs: Device, rhs: Device) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
