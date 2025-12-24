import SwiftUI

struct DeviceListView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var selectedFilter: DeviceStatus? = nil
    @State private var searchText = ""
    
    var filteredDevices: [Device] {
        MockData.devices.filter { device in
            (selectedFilter == nil || device.status == selectedFilter) &&
            (searchText.isEmpty || device.name.localizedCaseInsensitiveContains(searchText) || device.id.localizedCaseInsensitiveContains(searchText))
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Button(action: { presentationMode.wrappedValue.dismiss() }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(AppColors.primary)
                }
                
                Spacer()
                
                Text("Available Devices")
                    .font(AppFonts.bold(size: 20))
                    .foregroundColor(AppColors.primary)
                
                Spacer()
                
                Button(action: {}) {
                    HStack(spacing: 4) {
                        Image(systemName: "slider.horizontal.3")
                        Text("Filter")
                    }
                    .font(AppFonts.regular(size: 12))
                    .foregroundColor(AppColors.textSecondary)
                }
            }
            .padding()
            
            // Filter Chips
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    FilterChip(
                        title: "All",
                        color: AppColors.primary,
                        isSelected: selectedFilter == nil
                    ) {
                        selectedFilter = nil
                    }
                    
                    ForEach(DeviceStatus.allCases, id: \.self) { status in
                        FilterChip(
                            title: status.rawValue,
                            color: statusColor(status),
                            isSelected: selectedFilter == status
                        ) {
                            if selectedFilter == status {
                                selectedFilter = nil
                            } else {
                                selectedFilter = status
                            }
                        }
                    }
                }
                .padding(.horizontal)
            }
            .padding(.bottom)
            
            // Device List
            ScrollView {
                VStack(spacing: 15) {
                    ForEach(filteredDevices) { device in
                        NavigationLink(destination: DeviceDetailView(device: device)) {
                            DeviceCard(device: device)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
            
            Spacer()
        }
        .background(AppColors.backgroundSecondary.ignoresSafeArea())
        .navigationBarHidden(true)
    }
    
    func statusColor(_ status: DeviceStatus) -> Color {
        switch status {
        case .healthy: return AppColors.success
        case .serviceDue: return AppColors.warning
        case .offline: return AppColors.error
        }
    }
}

// MARK: - Filter Chip
struct FilterChip: View {
    let title: String
    let color: Color
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                if title != "All" {
                    Circle()
                        .fill(color)
                        .frame(width: 8, height: 8)
                }
                
                Text(title)
                    .font(AppFonts.medium(size: 12))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(isSelected ? AppColors.primary : Color.white)
            .foregroundColor(isSelected ? .white : AppColors.textSecondary)
            .cornerRadius(20)
            .shadow(color: Color.black.opacity(0.05), radius: 2)
        }
    }
}

// MARK: - Device Card
struct DeviceCard: View {
    let device: Device
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(device.name)
                        .font(AppFonts.bold(size: 16))
                        .foregroundColor(AppColors.textPrimary)
                    
                    Text("Device ID: \(device.id)")
                        .font(AppFonts.regular(size: 12))
                        .foregroundColor(AppColors.textSecondary)
                    
                    Text("Assigned Location: Room \(device.room) - Floor \(device.floor)")
                        .font(AppFonts.regular(size: 12))
                        .foregroundColor(AppColors.textSecondary)
                    
                    Text("Last Maintenance: \(timeAgo(device.lastMaintenance))")
                        .font(AppFonts.regular(size: 12))
                        .foregroundColor(AppColors.textSecondary)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 10) {
                    HStack(spacing: 4) {
                        Text("Status:")
                            .font(AppFonts.regular(size: 11))
                            .foregroundColor(AppColors.textSecondary)
                        StatusBadge(status: device.status)
                    }
                    
                    HStack(spacing: 4) {
                        Text("Usage Today:")
                            .font(AppFonts.regular(size: 11))
                            .foregroundColor(AppColors.textSecondary)
                        Text(device.usageToday)
                            .font(AppFonts.bold(size: 11))
                            .foregroundColor(AppColors.primary)
                    }
                    
                    HStack(spacing: 4) {
                        Text("Connectivity:")
                            .font(AppFonts.regular(size: 11))
                            .foregroundColor(AppColors.textSecondary)
                        Text(device.connectivity)
                            .font(AppFonts.bold(size: 11))
                            .foregroundColor(AppColors.primary)
                        Image(systemName: device.connectivity == "WiFi" ? "wifi" : "wifi.slash")
                            .font(.system(size: 10))
                            .foregroundColor(device.connectivity == "WiFi" ? AppColors.primary : AppColors.error)
                    }
                }
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    NavigationView {
        DeviceListView()
    }
}
