import SwiftUI

// MARK: - Tab Item Enum
enum TabItem: Int, CaseIterable {
    case dashboard = 0
    case serviceMaintenance = 1
    case scanDevice = 2
    case profile = 3
    
    var title: String {
        switch self {
        case .dashboard: return "Dashboard"
        case .serviceMaintenance: return "Service &\nMaintenance"
        case .scanDevice: return "Scan Device"
        case .profile: return "Profile"
        }
    }
    
    var iconName: String {
        switch self {
        case .dashboard: return "house.fill"
        case .serviceMaintenance: return "wrench.and.screwdriver.fill"
        case .scanDevice: return "camera.fill"
        case .profile: return "person.fill"
        }
    }
}

// MARK: - Main Tab View with Custom Tab Bar
struct MainTabView: View {
    @State private var selectedTab: TabItem = .dashboard
    @State private var showQRScanner = false
    
    init() {
        // Hide the default tab bar
        UITabBar.appearance().isHidden = true
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            // Tab Content
            TabView(selection: $selectedTab) {
                NavigationView {
                    DashboardView()
                }
                .tag(TabItem.dashboard)
                
                NavigationView {
                    ServiceMaintenanceView()
                }
                .tag(TabItem.serviceMaintenance)
                
                NavigationView {
                    ScanDeviceTabView()
                }
                .tag(TabItem.scanDevice)
                
                NavigationView {
                    ProfileView()
                }
                .tag(TabItem.profile)
            }
            
            // Custom Tab Bar
            CustomTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(.keyboard, edges: .bottom)
    }
}

// MARK: - Custom Tab Bar
struct CustomTabBar: View {
    @Binding var selectedTab: TabItem
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(TabItem.allCases, id: \.rawValue) { tab in
                TabBarButton(
                    tab: tab,
                    isSelected: selectedTab == tab,
                    action: { selectedTab = tab }
                )
            }
        }
        .padding(.horizontal, 8)
        .padding(.top, 12)
        .padding(.bottom, 20)
        .background(
            Color.white
                .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: -5)
        )
    }
}

// MARK: - Tab Bar Button
struct TabBarButton: View {
    let tab: TabItem
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                // Icon with background for selected state
                ZStack {
                    if isSelected {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(AppColors.primary)
                            .frame(width: 50, height: 40)
                    }
                    
                    Image(systemName: tab.iconName)
                        .font(.system(size: isSelected ? 18 : 22))
                        .foregroundColor(isSelected ? .white : .gray)
                }
                .frame(height: 40)
                
                // Label
                Text(tab.title)
                    .font(AppFonts.medium(size: 10))
                    .foregroundColor(isSelected ? AppColors.primary : .gray)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Scan Device Tab View (placeholder for tab navigation)
struct ScanDeviceTabView: View {
    @State private var showScanner = false
    
    var body: some View {
        VStack {
            Spacer()
            
            VStack(spacing: 20) {
                Image(systemName: "qrcode.viewfinder")
                    .font(.system(size: 80))
                    .foregroundColor(AppColors.primary)
                
                Text("Scan Device QR Code")
                    .font(AppFonts.bold(size: 20))
                    .foregroundColor(AppColors.primary)
                
                Text("Scan a device QR code to detect, configure or perform maintenance tasks")
                    .font(AppFonts.regular(size: 14))
                    .foregroundColor(AppColors.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            
            Spacer()
            
            BalleriaButton(title: "Start Scanning", style: .primary) {
                showScanner = true
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 100) // Extra padding for tab bar
        }
        .background(AppColors.backgroundSecondary.ignoresSafeArea())
        .navigationBarHidden(true)
        .fullScreenCover(isPresented: $showScanner) {
            TabQRScannerFlow()
        }
    }
}

// MARK: - Tab QR Scanner Flow
struct TabQRScannerFlow: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var currentStep: ScanFlowStep = .scanning
    
    enum ScanFlowStep {
        case scanning
        case deviceDetected
        case roomAssignment
        case configuration
        case success
    }
    
    var body: some View {
        ZStack {
            switch currentStep {
            case .scanning:
                QRScannerView(
                    onBack: { presentationMode.wrappedValue.dismiss() },
                    onDetected: { currentStep = .deviceDetected }
                )
            case .deviceDetected:
                DeviceDetectedView(
                    onContinue: { currentStep = .roomAssignment },
                    onBack: { currentStep = .scanning }
                )
            case .roomAssignment:
                RoomAssignmentView(
                    onContinue: { currentStep = .configuration },
                    onBack: { currentStep = .deviceDetected }
                )
            case .configuration:
                ConfigurationView(
                    onFinish: { currentStep = .success },
                    onBack: { currentStep = .roomAssignment }
                )
            case .success:
                SuccessView(onDone: { presentationMode.wrappedValue.dismiss() })
            }
        }
        .animation(.default, value: currentStep)
    }
}

#Preview {
    MainTabView()
}
