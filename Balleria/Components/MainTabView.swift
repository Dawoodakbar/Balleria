import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    @State private var showQRScanner = false
    
    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationView {
                DashboardView()
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Dashboard")
            }
            .tag(0)
            
            NavigationView {
                ServiceMaintenanceView()
            }
            .tabItem {
                Image(systemName: "wrench.and.screwdriver.fill")
                Text("Service &\nMaintenance")
            }
            .tag(1)
            
            NavigationView {
                ScanDeviceTabView()
            }
            .tabItem {
                Image(systemName: "qrcode.viewfinder")
                Text("Scan Device")
            }
            .tag(2)
            
            NavigationView {
                ProfileView()
            }
            .tabItem {
                Image(systemName: "person.fill")
                Text("Profile")
            }
            .tag(3)
        }
        .accentColor(AppColors.primary)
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
            .padding(.bottom, 40)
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

