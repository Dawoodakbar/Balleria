import SwiftUI

struct DashboardView: View {
    @State private var showDeviceList = false
    @State private var showFilter = false
    @State private var showChatbot = false
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    // Header with Filter
                    DashboardHeaderWithFilter(onFilterTap: { showFilter = true })
                        .padding(.horizontal, 20)
                        .padding(.top, 10)
                        .padding(.bottom, 20)
                    
                    // Dashboard Title
                    Text("Dashboard")
                        .font(AppFonts.bold(size: 28))
                        .foregroundColor(AppColors.primary)
                        .padding(.horizontal, 20)
                        .padding(.bottom, 20)
                    
                    // Today's Tasks Section
                    TodayTasksSection()
                        .padding(.bottom, 20)
                    
                    // Device Analysis Section
                    DeviceAnalysisSection()
                        .padding(.horizontal, 20)
                        .padding(.bottom, 20)
                    
                    // Service & Maintenance Section
                    ServiceMaintenanceSection()
                        .padding(.horizontal, 20)
                        .padding(.bottom, 20)
                    
                    // Device Management Section
                    DeviceManagementSection(onSeeAll: { showDeviceList = true })
                        .padding(.horizontal, 20)
                }
                .padding(.bottom, 100)
            }
            .background(AppColors.backgroundSecondary.ignoresSafeArea())
            
            // Floating Chatbot Button
            FloatingChatButton(action: { showChatbot = true })
                .padding(.trailing, 20)
                .padding(.bottom, 20)
        }
        .navigationBarHidden(true)
        .sheet(isPresented: $showFilter) {
            DashboardFilterView()
        }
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

// MARK: - Dashboard Header with Filter
struct DashboardHeaderWithFilter: View {
    var onFilterTap: () -> Void
    
    var body: some View {
        HStack {
            HStack(spacing: 12) {
                Image(systemName: "wave.3.right")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(AppColors.primary)
                    .rotationEffect(.degrees(-90))
                
                Text("Bellaria")
                    .font(AppFonts.bold(size: 28))
                    .foregroundColor(AppColors.primary)
            }
            
            Spacer()
            
            // Filter Button
            Button(action: onFilterTap) {
                HStack(spacing: 6) {
                    Image(systemName: "line.3.horizontal.decrease.circle")
                        .font(.system(size: 20))
                    Text("Filter")
                        .font(AppFonts.medium(size: 14))
                }
                .foregroundColor(AppColors.primary)
            }
            
            // Profile Picture
            Circle()
                .fill(AppColors.primary.opacity(0.1))
                .frame(width: 45, height: 45)
                .overlay(
                    Image(systemName: "person.fill")
                        .font(.system(size: 20))
                        .foregroundColor(AppColors.primary)
                )
        }
    }
}

// MARK: - Today's Tasks Section
struct TodayTasksSection: View {
    
    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Today's Tasks")
                .font(AppFonts.bold(size: 18))
                .foregroundColor(AppColors.primary)
                .padding(.horizontal, 20)
            
            LazyVGrid(columns: columns, spacing: 12) {
                TodayTaskCard(
                    icon: "toilet.fill",
                    title: "Toilets To Clean",
                    count: 92
                )
                
                TodayTaskCard(
                    icon: "battery.25",
                    title: "Low Battery Devices",
                    count: 10
                )
                
                TodayTaskCard(
                    icon: "air.purifier",
                    title: "Cartridge Replacement",
                    count: 7
                )
            }
            .padding(.horizontal, 20)
        }
    }
}


// MARK: - Today Task Card
struct TodayTaskCard: View {
    let icon: String
    let title: String
    let count: Int
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 16) {
                ZStack {
                    Circle()
                        .fill(AppColors.backgroundSecondary)
                        .frame(width: 50, height: 50)
                    
                    Image(systemName: icon)
                        .font(.system(size: 24))
                        .foregroundColor(AppColors.textPrimary)
                }
                
                Text(title)
                    .font(AppFonts.regular(size: 13))
                    .foregroundColor(AppColors.textSecondary)
                    .multilineTextAlignment(.leading)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
                
                Text("\(count)")
                    .font(AppFonts.bold(size: 32))
                    .foregroundColor(AppColors.textPrimary)
            }
        .frame(width: 120, height: 140, alignment: .leading)
            .padding(20)
            .background(Color.white)
            .cornerRadius(15)
            .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
        }
        
}

// MARK: - Device Analysis Section
struct DeviceAnalysisSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Device Analysis")
                .font(AppFonts.bold(size: 18))
                .foregroundColor(AppColors.primary)
            
            VStack(alignment: .leading, spacing: 20) {
                HStack(spacing: 8) {
                    Image(systemName: "sum")
                        .font(.system(size: 20))
                        .foregroundColor(AppColors.primary)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Total Devices")
                            .font(AppFonts.medium(size: 13))
                            .foregroundColor(AppColors.textSecondary)
                        Text("9,129")
                            .font(AppFonts.bold(size: 22))
                            .foregroundColor(AppColors.textPrimary)
                    }
                    
                    Spacer()
                }
                
                VStack(spacing: 16) {
                    AnalysisProgressBar(
                        title: "Healthy Devices",
                        percentage: 45,
                        count: 4086,
                        color: AppColors.success
                    )
                    
                    AnalysisProgressBar(
                        title: "Service Due",
                        percentage: 33,
                        count: 3043,
                        color: AppColors.warning
                    )
                    
                    AnalysisProgressBar(
                        title: "Offline/Theft",
                        percentage: 20,
                        count: 2000,
                        color: AppColors.error
                    )
                }
            }
            .padding(20)
            .background(Color.white)
            .cornerRadius(15)
            .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
        }
    }
}

struct AnalysisProgressBar: View {
    let title: String
    let percentage: Int
    let count: Int
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title)
                    .font(AppFonts.medium(size: 14))
                    .foregroundColor(AppColors.textPrimary)
                
                Text("\(percentage)%")
                    .font(AppFonts.semiBold(size: 14))
                    .foregroundColor(AppColors.textPrimary)
                
                Spacer()
                
                Text("\(count)")
                    .font(AppFonts.semiBold(size: 14))
                    .foregroundColor(AppColors.textSecondary)
            }
            
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.gray.opacity(0.2))
                        .frame(height: 8)
                    
                    RoundedRectangle(cornerRadius: 4)
                        .fill(color)
                        .frame(width: geometry.size.width * CGFloat(percentage) / 100, height: 8)
                }
            }
            .frame(height: 8)
        }
    }
}

// MARK: - Service & Maintenance Section
struct ServiceMaintenanceSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(alignment: .leading, spacing: 16) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Service & Maintenance")
                            .font(AppFonts.bold(size: 18))
                            .foregroundColor(AppColors.primary)
                        Text("Recently Scheduled")
                            .font(AppFonts.medium(size: 13))
                            .foregroundColor(AppColors.textSecondary)
                    }
                    
                    Spacer()
                    
                    Button(action: {}) {
                        Text("See all")
                            .font(AppFonts.semiBold(size: 13))
                            .foregroundColor(AppColors.primary)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)
                
                // Maintenance Items
                VStack(spacing: 0) {
                    MaintenanceItemRow(
                        title: "Battery Replacement",
                        subtitle: "#12098 AirSeat - Floor 01 - Room 102",
                        timeLabel: "Today",
                        showDivider: true
                    )
                    
                    MaintenanceItemRow(
                        title: "Cartridge Replacement",
                        subtitle: "#S12098 AirCube - Floor 02 - Room 104",
                        timeLabel: "1 day ago",
                        showDivider: false
                    )
                }
                .padding(.bottom, 20)
            }
        }
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

struct MaintenanceItemRow: View {
    let title: String
    let subtitle: String
    let timeLabel: String
    let showDivider: Bool
    
    var body: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 12) {
                Text(title)
                    .font(AppFonts.bold(size: 14))
                    .foregroundColor(AppColors.textPrimary)
                
                Text(subtitle)
                    .font(AppFonts.regular(size: 12))
                    .foregroundColor(AppColors.textSecondary)
                
                HStack {
                    Button(action: {}) {
                        Text("Mark As Complete")
                            .font(AppFonts.semiBold(size: 11))
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(AppColors.primary)
                            .cornerRadius(15)
                    }
                    
                    Spacer()
                    
                    Text(timeLabel)
                        .font(AppFonts.regular(size: 11))
                        .foregroundColor(AppColors.textSecondary)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            
            if showDivider {
                Divider()
                    .background(Color.gray.opacity(0.2))
                    .padding(.horizontal, 20)
            }
        }
    }
}

// MARK: - Device Management Section
struct DeviceManagementSection: View {
    var onSeeAll: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Device Management")
                    .font(AppFonts.bold(size: 18))
                    .foregroundColor(AppColors.primary)
                
                Spacer()
                
                Button(action: onSeeAll) {
                    Text("See all")
                        .font(AppFonts.semiBold(size: 13))
                        .foregroundColor(AppColors.primary)
                }
            }
            
            VStack(spacing: 12) {
                ForEach(MockData.devices.prefix(2)) { device in
                    NavigationLink(destination: DeviceDetailView(device: device)) {
                        DeviceManagementCard(device: device)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
        }
    }
}

// MARK: - Device Management Card
struct DeviceManagementCard: View {
    let device: Device
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                HStack(spacing: 6) {
                    Image(systemName: "aqi.medium")
                        .font(.system(size: 16))
                        .foregroundColor(AppColors.primary)
                    
                    Text("AirCube \(device.id)")
                        .font(AppFonts.bold(size: 14))
                        .foregroundColor(AppColors.primary)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(AppColors.textSecondary)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                InfoRow(label: "Device ID:", value: "123455")
                InfoRow(label: "Assigned Location:", value: "Room 102 - Floor 01")
                InfoRow(label: "Last Maintenance:", value: "2 days ago")
                
                HStack {
                    Text("Status:")
                        .font(AppFonts.regular(size: 12))
                        .foregroundColor(AppColors.textSecondary)
                    HStack(spacing: 4) {
                        Circle()
                            .fill(AppColors.success)
                            .frame(width: 8, height: 8)
                        Text("Healthy")
                            .font(AppFonts.semiBold(size: 11))
                            .foregroundColor(AppColors.success)
                    }
                }
                
                HStack {
                    HStack(spacing: 4) {
                        Text("Usage Today:")
                            .font(AppFonts.regular(size: 11))
                            .foregroundColor(AppColors.textSecondary)
                        Text("4 uses")
                            .font(AppFonts.semiBold(size: 11))
                            .foregroundColor(AppColors.textPrimary)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 4) {
                        Text("Connectivity:")
                            .font(AppFonts.regular(size: 11))
                            .foregroundColor(AppColors.textSecondary)
                        Text("Wifi")
                            .font(AppFonts.semiBold(size: 11))
                            .foregroundColor(AppColors.primary)
                    }
                }
            }
            
            // Warning Banner
            HStack(spacing: 8) {
                Image(systemName: "exclamationmark.circle.fill")
                    .font(.system(size: 14))
                    .foregroundColor(AppColors.error)
                
                Text("Device moved out of assigned area")
                    .font(AppFonts.semiBold(size: 11))
                    .foregroundColor(AppColors.error)
                
                Spacer()
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(AppColors.error.opacity(0.1))
            .cornerRadius(8)
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}


#Preview {
    NavigationView {
        DashboardView()
    }
}
