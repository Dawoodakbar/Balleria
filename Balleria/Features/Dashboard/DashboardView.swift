import SwiftUI

struct DashboardView: View {
    @State private var showDeviceList = false
    @State private var showFilter = false
    @State private var showChatbot = false
    
    // Filter states
    @State private var selectedLocations: Set<String> = []
    @State private var selectedDeviceTypes: Set<String> = []
    @State private var selectedStatuses: Set<String> = []
    @State private var selectedRooms: Set<String> = []
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            // Main Content
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    // Header with Filter
                    DashboardHeaderWithFilter(
                        showFilter: $showFilter
                    )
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
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    FloatingChatButton(action: { showChatbot = true })
                        .padding(.trailing, 20)
                        .padding(.bottom, 20)
                }
            }
            
            // Filter Dropdown Overlay
            if showFilter {
                FilterDropdownOverlay(
                    isPresented: $showFilter,
                    selectedLocations: $selectedLocations,
                    selectedDeviceTypes: $selectedDeviceTypes,
                    selectedStatuses: $selectedStatuses,
                    selectedRooms: $selectedRooms
                )
                .padding(.top, 60)
                .padding(.trailing, 20)
                .transition(.opacity.combined(with: .scale(scale: 0.95, anchor: .topTrailing)))
            }
        }
        .animation(.easeInOut(duration: 0.2), value: showFilter)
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

// MARK: - Filter Dropdown Overlay
struct FilterDropdownOverlay: View {
    @Binding var isPresented: Bool
    @Binding var selectedLocations: Set<String>
    @Binding var selectedDeviceTypes: Set<String>
    @Binding var selectedStatuses: Set<String>
    @Binding var selectedRooms: Set<String>
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 16) {
                    FilterDropdownSection(
                        title: "Location",
                        options: ["Floor 1", "Floor 2"],
                        selected: $selectedLocations
                    )
                    
                    FilterDropdownSection(
                        title: "Device Type",
                        options: ["AirSeat", "AirCube"],
                        selected: $selectedDeviceTypes
                    )
                    
                    FilterDropdownSection(
                        title: "Status",
                        options: ["Healthy", "Service Due", "Offline"],
                        selected: $selectedStatuses
                    )
                    
                    FilterDropdownSection(
                        title: "Room no",
                        options: ["Room-102", "Room-103", "Room-104"],
                        selected: $selectedRooms
                    )
                }
                .padding(16)
            }
            .frame(maxHeight: 350)
            
            // Apply Filter Button
            Button(action: { isPresented = false }) {
                Text("Apply Filter")
                    .font(AppFonts.semiBold(size: 14))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 44)
                    .background(AppColors.primary)
                    .cornerRadius(22)
            }
            .padding(16)
        }
        .frame(width: 200)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.15), radius: 10, x: 0, y: 5)
    }
}

// MARK: - Filter Dropdown Section
struct FilterDropdownSection: View {
    let title: String
    let options: [String]
    @Binding var selected: Set<String>
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(AppFonts.semiBold(size: 12))
                .foregroundColor(AppColors.textSecondary)
            
            VStack(spacing: 4) {
                ForEach(options, id: \.self) { option in
                    Button(action: {
                        if selected.contains(option) {
                            selected.remove(option)
                        } else {
                            selected.insert(option)
                        }
                    }) {
                        HStack {
                            Text(option)
                                .font(AppFonts.regular(size: 12))
                                .foregroundColor(AppColors.textPrimary)
                            
                            Spacer()
                            
                            if selected.contains(option) {
                                Image(systemName: "checkmark")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(AppColors.primary)
                            }
                        }
                        .padding(.vertical, 6)
                    }
                }
            }
        }
    }
}

// MARK: - Dashboard Header with Filter
struct DashboardHeaderWithFilter: View {
    @Binding var showFilter: Bool
    
    var body: some View {
        HStack {
            // Logo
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
            Button(action: { showFilter.toggle() }) {
                HStack(spacing: 6) {
                    Image(systemName: "line.3.horizontal.decrease.circle")
                        .font(.system(size: 16))
                    Text("Filter")
                        .font(AppFonts.medium(size: 14))
                }
                .foregroundColor(AppColors.primary)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color.white)
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                )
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
                        Text("Service & Maintainence")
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
                InfoRow(label: "Assigned Location:", value: "Room \(device.room) - Floor \(device.floor)")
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
