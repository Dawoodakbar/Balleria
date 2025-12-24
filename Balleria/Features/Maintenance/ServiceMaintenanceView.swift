import SwiftUI

struct ServiceMaintenanceView: View {
    @State private var selectedTab: MaintenanceType = .cleaning
    @State private var showCartridgeReplacement = false
    @State private var showBatteryReplacement = false
    @State private var showCleaningConfirmation = false
    @State private var showIssueReport = false
    @State private var selectedTask: MaintenanceTask? = nil
    
    var body: some View {
        VStack(spacing: 0) {
            // Custom Header
            HStack {
                Spacer()
                
                Text(selectedTab == .completed ? "Maintenance History" : "Service & Maintenance")
                    .font(AppFonts.bold(size: 20))
                    .foregroundColor(AppColors.primary)
                
                Spacer()
                
                Button(action: {}) {
                    Image(systemName: "qrcode.viewfinder")
                        .font(.title2)
                        .foregroundColor(AppColors.primary)
                }
            }
            .padding()
            
            // Tab Picker
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(MaintenanceType.allCases, id: \.self) { type in
                        MaintenanceTabButton(
                            title: type.rawValue,
                            isSelected: selectedTab == type
                        ) {
                            withAnimation {
                                selectedTab = type
                            }
                        }
                    }
                }
                .padding(.horizontal)
            }
            .padding(.bottom)
            
            // Content based on selected tab
            if selectedTab == .completed {
                MaintenanceHistoryView()
            } else {
                MaintenanceTaskList(
                    type: selectedTab,
                    onMarkComplete: { task in
                        selectedTask = task
                        showConfirmationSheet(for: task.type)
                    },
                    onReportIssue: {
                        showIssueReport = true
                    }
                )
            }
            
            Spacer()
        }
        .navigationBarHidden(true)
        .background(AppColors.backgroundSecondary.ignoresSafeArea())
        .sheet(isPresented: $showCartridgeReplacement) {
            CartridgeReplacementView(isPresented: $showCartridgeReplacement)
                .presentationDetents([.medium, .large])
        }
        .sheet(isPresented: $showBatteryReplacement) {
            BatteryReplacementView(isPresented: $showBatteryReplacement)
                .presentationDetents([.medium, .large])
        }
        .sheet(isPresented: $showCleaningConfirmation) {
            CleaningConfirmationView(isPresented: $showCleaningConfirmation)
                .presentationDetents([.medium, .large])
        }
        .sheet(isPresented: $showIssueReport) {
            IssueReportPopup(isPresented: $showIssueReport)
                .presentationDetents([.medium])
        }
    }
    
    private func showConfirmationSheet(for type: MaintenanceType) {
        switch type {
        case .cleaning:
            showCleaningConfirmation = true
        case .battery:
            showBatteryReplacement = true
        case .cartridge:
            showCartridgeReplacement = true
        case .completed:
            break
        }
    }
}

// MARK: - Maintenance Tab Button
struct MaintenanceTabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppFonts.medium(size: 14))
                .padding(.horizontal, 18)
                .padding(.vertical, 10)
                .background(isSelected ? AppColors.primary : Color.gray.opacity(0.1))
                .foregroundColor(isSelected ? .white : .black)
                .cornerRadius(20)
        }
    }
}

// MARK: - Maintenance Task List
struct MaintenanceTaskList: View {
    let type: MaintenanceType
    var onMarkComplete: ((MaintenanceTask) -> Void)? = nil
    var onReportIssue: (() -> Void)? = nil
    
    var tasks: [MaintenanceTask] {
        switch type {
        case .cleaning: return MockData.cleaningTasks
        case .battery: return MockData.batteryTasks
        case .cartridge: return MockData.cartridgeTasks
        case .completed: return []
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(descriptionForType(type))
                .font(AppFonts.regular(size: 14))
                .foregroundColor(AppColors.textSecondary)
                .padding(.horizontal)
            
            ScrollView {
                VStack(spacing: 15) {
                    if tasks.isEmpty {
                        EmptyTasksView(type: type)
                    } else {
                        ForEach(tasks) { task in
                            MaintenanceTaskCard(
                                task: task,
                                onMarkComplete: { onMarkComplete?(task) },
                                onReportIssue: onReportIssue
                            )
                        }
                    }
                }
                .padding()
            }
        }
    }
    
    func descriptionForType(_ type: MaintenanceType) -> String {
        switch type {
        case .cleaning: return "Cleaning: Every 2 days or after 50 uses"
        case .battery: return "Battery: Replace every 6 months or if < 20%"
        case .cartridge: return "Fragrance: Replace every 200 hrs of use"
        default: return ""
        }
    }
}

// MARK: - Maintenance Task Card
struct MaintenanceTaskCard: View {
    let task: MaintenanceTask
    var isCompact: Bool = false
    var onMarkComplete: (() -> Void)? = nil
    var onReportIssue: (() -> Void)? = nil
    
    var body: some View {
        HStack(spacing: 12) {
            // Icon
            VStack {
                Image(systemName: task.iconName ?? iconForType(task.type))
                    .font(.system(size: isCompact ? 16 : 22))
                    .foregroundColor(AppColors.primary)
            }
            .frame(width: isCompact ? 40 : 50, height: isCompact ? 40 : 50)
            .background(AppColors.backgroundSecondary)
            .cornerRadius(10)
            
            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 4) {
                    Text(task.deviceName)
                        .font(AppFonts.bold(size: isCompact ? 12 : 14))
                        .foregroundColor(AppColors.textPrimary)
                    
                    if !task.deviceId.isEmpty {
                        Text(task.deviceId)
                            .font(AppFonts.regular(size: isCompact ? 10 : 12))
                            .foregroundColor(AppColors.textSecondary)
                    }
                }
                
                if let level = task.levelPercentage {
                    Text("\(levelLabel(task.type)) \(level)%")
                        .font(AppFonts.bold(size: isCompact ? 10 : 12))
                        .foregroundColor(AppColors.error)
                }
                
                Text("Room \(task.room) - Floor \(task.floor)")
                    .font(AppFonts.regular(size: isCompact ? 10 : 12))
                    .foregroundColor(AppColors.textSecondary)
                
                if !isCompact {
                    Text(task.type == .cleaning ? "Last done: \(timeAgo(task.lastDone))" : "Last checked: \(timeAgo(task.lastDone))")
                        .font(AppFonts.regular(size: 11))
                        .foregroundColor(AppColors.textSecondary)
                }
            }
            
            Spacer()
            
            VStack(spacing: 8) {
                Button(action: { onMarkComplete?() }) {
                    Text(buttonTitle)
                        .font(AppFonts.semiBold(size: isCompact ? 9 : 10))
                        .foregroundColor(.white)
                        .padding(.horizontal, isCompact ? 8 : 12)
                        .padding(.vertical, isCompact ? 6 : 8)
                        .background(AppColors.primary)
                        .cornerRadius(8)
                }
                
                if !isCompact && onReportIssue != nil {
                    Button(action: { onReportIssue?() }) {
                        Text("Report issue")
                            .font(AppFonts.regular(size: 10))
                            .foregroundColor(AppColors.primary)
                    }
                }
            }
        }
        .padding(isCompact ? 10 : 15)
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
        .padding(.horizontal, isCompact ? 15 : 0)
    }
    
    var buttonTitle: String {
        if isCompact {
            return "Mark As Complete"
        }
        switch task.type {
        case .cleaning: return "Mark As Cleaned"
        case .battery: return "Mark As Replaced"
        case .cartridge: return "Mark As Replaced"
        default: return "Complete"
        }
    }
    
    func levelLabel(_ type: MaintenanceType) -> String {
        switch type {
        case .battery: return "Battery"
        case .cartridge: return "Fragrance Level"
        default: return ""
        }
    }
    
    func iconForType(_ type: MaintenanceType) -> String {
        switch type {
        case .cleaning: return "toilet"
        case .battery: return "bolt.fill"
        case .cartridge: return "air.purifier"
        default: return "gear"
        }
    }
}

// MARK: - Empty Tasks View
struct EmptyTasksView: View {
    let type: MaintenanceType
    
    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            
            Image(systemName: iconForType(type))
                .font(.system(size: 60))
                .foregroundColor(AppColors.primary.opacity(0.3))
            
            Text(message)
                .font(AppFonts.bold(size: 18))
                .foregroundColor(AppColors.primary)
                .multilineTextAlignment(.center)
            
            Text("No action needed at this moment")
                .font(AppFonts.regular(size: 14))
                .foregroundColor(AppColors.textSecondary)
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 80)
    }
    
    var message: String {
        switch type {
        case .cartridge: return "All Fragrance Cartridges\nare at Healthy Levels!"
        case .battery: return "All Batteries\nare at Healthy Levels!"
        case .cleaning: return "All Devices\nare Clean!"
        default: return "No tasks pending"
        }
    }
    
    func iconForType(_ type: MaintenanceType) -> String {
        switch type {
        case .cleaning: return "sparkles"
        case .battery: return "battery.100.bolt"
        case .cartridge: return "air.purifier"
        default: return "checkmark.circle"
        }
    }
}

#Preview {
    ServiceMaintenanceView()
}
