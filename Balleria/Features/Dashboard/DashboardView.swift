import SwiftUI

struct DashboardView: View {
    @State private var showDeviceList = false
    @State private var selectedDeviceFilter: DeviceStatus? = nil
    @State private var showChatbot = false
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            ScrollView {
                VStack(alignment: .leading, spacing: 25) {
                    // Header
                    DashboardHeader()
                    
                    // Today's Tasks
                    DashboardSection(title: "Today's Tasks", showFilter: true) {
                        if MockData.todaysTasks.isEmpty {
                            EmptySectionView(icon: "list.bullet.rectangle.portrait", message: "No Tasks to show")
                        } else {
                            VStack(spacing: 12) {
                                ForEach(MockData.todaysTasks) { task in
                                    TodayTaskCard(task: task)
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    
                    // Device Analysis
                    DashboardSection(title: "Device Analysis") {
                        DeviceAnalysisCard()
                    }
                    
                    // Service & Maintenance
                    DashboardSection(title: "Service & Maintenance", subtitle: "Recently Scheduled", showSeeAll: true) {
                        VStack(spacing: 12) {
                            MaintenanceTaskCard(task: MockData.cleaningTasks[0], isCompact: true)
                            MaintenanceTaskCard(task: MockData.batteryTasks[0], isCompact: true)
                        }
                    }
                    
                    // Device Management
                    DashboardSection(title: "Device Management", showSeeAll: true, onSeeAll: { showDeviceList = true }) {
                        VStack(spacing: 15) {
                            ForEach(MockData.devices) { device in
                                NavigationLink(destination: DeviceDetailView(device: device)) {
                                    DeviceStatusCard(device: device)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                    }
                }
                .padding(.bottom, 100) // Extra padding for floating button
            }
            
            // Floating Chatbot Button
            FloatingChatButton {
                showChatbot = true
            }
            .padding(.trailing, 20)
            .padding(.bottom, 20)
        }
        .background(AppColors.backgroundSecondary.ignoresSafeArea())
        .navigationBarHidden(true)
        .sheet(isPresented: $showDeviceList) {
            NavigationView {
                DeviceListView()
            }
        }
        .fullScreenCover(isPresented: $showChatbot) {
            ChatView()
        }
    }
}

// MARK: - Dashboard Header
struct DashboardHeader: View {
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text("Bellaria")
                    .font(AppFonts.bold(size: 24))
                    .foregroundColor(AppColors.textPrimary)
                Text("Dashboard")
                    .font(AppFonts.bold(size: 20))
                    .foregroundColor(AppColors.primary)
            }
            
            Spacer()
            
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .frame(width: 40, height: 40)
                .foregroundColor(AppColors.primary)
        }
        .padding(.horizontal)
        .padding(.top, 10)
    }
}

// MARK: - Today Task Card
struct TodayTaskCard: View {
    let task: MaintenanceTask
    
    var body: some View {
        HStack(spacing: 12) {
            // Icon
            VStack {
                Image(systemName: task.iconName ?? "checkmark.circle")
                    .font(.system(size: 20))
                    .foregroundColor(AppColors.primary)
            }
            .frame(width: 45, height: 45)
            .background(AppColors.backgroundSecondary)
            .cornerRadius(10)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(task.deviceName)
                    .font(AppFonts.bold(size: 14))
                    .foregroundColor(AppColors.textPrimary)
                
                Text("Room \(task.room) - Floor \(task.floor)")
                    .font(AppFonts.regular(size: 12))
                    .foregroundColor(AppColors.textSecondary)
                
                Text(task.type.rawValue)
                    .font(AppFonts.medium(size: 12))
                    .foregroundColor(AppColors.primary)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(AppColors.textSecondary)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

// MARK: - Device Analysis Card
struct DeviceAnalysisCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                VStack(alignment: .leading) {
                    Text("Total Devices")
                        .font(AppFonts.medium(size: 14))
                        .foregroundColor(AppColors.textSecondary)
                    Text("\(MockData.totalDeviceCount)")
                        .font(AppFonts.bold(size: 28))
                        .foregroundColor(AppColors.primary)
                }
                
                Spacer()
                
                // Mini chart visualization
                HStack(spacing: 8) {
                    AnalysisMiniBox(count: 92, label: "Healthy", color: AppColors.success)
                    AnalysisMiniBox(count: 10, label: "Due", color: AppColors.warning)
                    AnalysisMiniBox(count: 7, label: "Offline", color: AppColors.error)
                }
            }
            
            VStack(spacing: 12) {
                AnalysisRow(title: "Healthy Devices", percentage: 60, count: 300, color: AppColors.success)
                AnalysisRow(title: "Service Due", percentage: 20, count: 100, color: AppColors.warning)
                AnalysisRow(title: "Offline/Theft", percentage: 20, count: 100, color: AppColors.error)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
        .padding(.horizontal)
    }
}

struct AnalysisMiniBox: View {
    let count: Int
    let label: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 4) {
            Text("\(count)")
                .font(AppFonts.bold(size: 16))
                .foregroundColor(color)
            Text(label)
                .font(AppFonts.regular(size: 10))
                .foregroundColor(AppColors.textSecondary)
        }
        .frame(width: 55, height: 50)
        .background(color.opacity(0.1))
        .cornerRadius(8)
    }
}

struct AnalysisRow: View {
    let title: String
    let percentage: Int
    var count: Int? = nil
    let color: Color
    
    var body: some View {
        HStack(spacing: 15) {
            ZStack {
                Circle()
                    .stroke(color.opacity(0.2), lineWidth: 4)
                Circle()
                    .trim(from: 0, to: CGFloat(percentage) / 100)
                    .stroke(color, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                
                Text("\(percentage)%")
                    .font(AppFonts.bold(size: 10))
                    .foregroundColor(color)
            }
            .frame(width: 35, height: 35)
            
            Text(title)
                .font(AppFonts.medium(size: 14))
                .foregroundColor(AppColors.textPrimary)
            
            Spacer()
            
            if let count = count {
                Text("\(count)")
                    .font(AppFonts.semiBold(size: 14))
                    .foregroundColor(AppColors.textSecondary)
            }
        }
    }
}

struct DeviceStatusCard: View {
    let device: Device
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                HStack(spacing: 4) {
                    Text(device.id)
                        .font(AppFonts.bold(size: 14))
                        .foregroundColor(AppColors.primary)
                    Text(device.name)
                        .font(AppFonts.medium(size: 14))
                        .foregroundColor(AppColors.textPrimary)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(AppColors.textSecondary)
            }
            
            Text("Assigned Location: Room \(device.room) - Floor \(device.floor)")
                .font(AppFonts.regular(size: 12))
                .foregroundColor(AppColors.textSecondary)
            
            Text("Last Maintenance: \(timeAgo(device.lastMaintenance))")
                .font(AppFonts.regular(size: 12))
                .foregroundColor(AppColors.textSecondary)
            
            HStack {
                Text("Status:")
                    .font(AppFonts.regular(size: 12))
                    .foregroundColor(AppColors.textSecondary)
                StatusBadge(status: device.status)
            }
            
            HStack(spacing: 20) {
                HStack(spacing: 4) {
                    Text("Usage Today:")
                        .font(AppFonts.regular(size: 11))
                        .foregroundColor(AppColors.textSecondary)
                    Text(device.usageToday)
                        .font(AppFonts.bold(size: 11))
                        .foregroundColor(AppColors.textPrimary)
                }
                
                HStack(spacing: 4) {
                    Text("Connectivity:")
                        .font(AppFonts.regular(size: 11))
                        .foregroundColor(AppColors.textSecondary)
                    Text(device.connectivity)
                        .font(AppFonts.bold(size: 11))
                        .foregroundColor(AppColors.primary)
                    Image(systemName: "wifi")
                        .font(.system(size: 10))
                        .foregroundColor(AppColors.primary)
                }
            }
            
            // Status indicator bar
            if device.status != .healthy {
                HStack {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .font(.system(size: 12))
                        .foregroundColor(device.status == .serviceDue ? AppColors.warning : AppColors.error)
                    
                    Text(device.status == .serviceDue ? "Recommended to schedule maintenance" : "Device needs attention")
                        .font(AppFonts.semiBold(size: 11))
                        .foregroundColor(device.status == .serviceDue ? AppColors.warning : AppColors.error)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background((device.status == .serviceDue ? AppColors.warning : AppColors.error).opacity(0.1))
                .cornerRadius(8)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
        .padding(.horizontal)
    }
}

struct DashboardSection<Content: View>: View {
    let title: String
    var subtitle: String? = nil
    var showFilter: Bool = false
    var showSeeAll: Bool = false
    var onSeeAll: (() -> Void)? = nil
    let content: Content
    
    init(title: String, subtitle: String? = nil, showFilter: Bool = false, showSeeAll: Bool = false, onSeeAll: (() -> Void)? = nil, @ViewBuilder content: () -> Content) {
        self.title = title
        self.subtitle = subtitle
        self.showFilter = showFilter
        self.showSeeAll = showSeeAll
        self.onSeeAll = onSeeAll
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(AppFonts.bold(size: 18))
                        .foregroundColor(AppColors.primary)
                    if let sub = subtitle {
                        Text(sub)
                            .font(AppFonts.medium(size: 14))
                            .foregroundColor(AppColors.textSecondary)
                    }
                }
                
                Spacer()
                
                if showFilter {
                    Button(action: {}) {
                        HStack(spacing: 4) {
                            Image(systemName: "slider.horizontal.3")
                            Text("Filter")
                        }
                        .font(AppFonts.medium(size: 12))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.white)
                        .cornerRadius(6)
                        .shadow(color: Color.black.opacity(0.05), radius: 2)
                    }
                }
                
                if showSeeAll {
                    Button(action: { onSeeAll?() }) {
                        Text("See all")
                            .font(AppFonts.semiBold(size: 12))
                            .foregroundColor(AppColors.primary)
                    }
                }
            }
            .padding(.horizontal)
            
            content
        }
    }
}

#Preview {
    DashboardView()
}
