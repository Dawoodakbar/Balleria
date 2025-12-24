import SwiftUI
import MapKit

struct DeviceDetailView: View {
    let device: Device
    @Environment(\.presentationMode) var presentationMode
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
    )
    @State private var showReportActivity = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            ZStack(alignment: .topLeading) {
                AppColors.primary.ignoresSafeArea()
                
                VStack(spacing: 20) {
                    HStack {
                        Button(action: { presentationMode.wrappedValue.dismiss() }) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(AppColors.primary)
                                .padding(10)
                                .background(Color.white)
                                .clipShape(Circle())
                        }
                        
                        Spacer()
                        
                        Text("Device Detail")
                            .font(AppFonts.bold(size: 20))
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        Spacer().frame(width: 40)
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                }
                
                // Content Card
                VStack {
                    Spacer().frame(height: 80)
                    ZStack(alignment: .top) {
                        AppColors.backgroundSecondary
                            .cornerRadius(30, corners: [.topLeft, .topRight])
                        
                        ScrollView {
                            VStack(alignment: .leading, spacing: 20) {
                                // Theft Protection Card
                                TheftProtectionCard(device: device, region: $region)
                                
                                Spacer().frame(height: 20)
                                
                                // Action Buttons
                                VStack(spacing: 15) {
                                    Button(action: { presentationMode.wrappedValue.dismiss() }) {
                                        Text("Mark as verified")
                                            .font(AppFonts.bold(size: 16))
                                            .foregroundColor(.white)
                                            .frame(maxWidth: .infinity)
                                            .frame(height: 55)
                                            .background(AppColors.primary)
                                            .cornerRadius(27.5)
                                    }
                                    
                                    NavigationLink(destination: ReportIssueView(device: device)) {
                                        Text("Report Suspicious Activities")
                                            .font(AppFonts.bold(size: 16))
                                            .foregroundColor(.white)
                                            .frame(maxWidth: .infinity)
                                            .frame(height: 55)
                                            .background(AppColors.primary)
                                            .cornerRadius(27.5)
                                    }
                                }
                                .padding(.horizontal, 24)
                                .padding(.bottom, 30)
                            }
                        }
                    }
                }
            }
        }
        .navigationBarHidden(true)
        .background(AppColors.primary.ignoresSafeArea())
    }
}

// MARK: - Theft Protection Card
struct TheftProtectionCard: View {
    let device: Device
    @Binding var region: MKCoordinateRegion
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Theft Protection & Location Info")
                .font(AppFonts.bold(size: 18))
                .foregroundColor(AppColors.primary)
            
            HStack {
                Text("Assigned Location:")
                    .font(AppFonts.semiBold(size: 14))
                    .foregroundColor(AppColors.textSecondary)
                Text("Room \(device.room) - Floor \(device.floor)")
                    .font(AppFonts.bold(size: 14))
                    .foregroundColor(AppColors.primary)
            }
            
            // Map
            ZStack {
                Map(coordinateRegion: $region)
                    .frame(height: 180)
                    .cornerRadius(15)
                
                // Location pin overlay
                VStack {
                    Circle()
                        .fill(AppColors.error.opacity(0.3))
                        .frame(width: 60, height: 60)
                    
                    Circle()
                        .fill(AppColors.error)
                        .frame(width: 12, height: 12)
                        .overlay(Circle().stroke(Color.white, lineWidth: 2))
                }
            }
            
            // Location History
            LocationHistorySection()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
        .padding(.horizontal)
        .padding(.top, 20)
    }
}

// MARK: - Location History Section
struct LocationHistorySection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Location History↓")
                .font(AppFonts.bold(size: 16))
                .foregroundColor(AppColors.primary)
            
            VStack(spacing: 0) {
                ForEach(Array(MockData.locationHistory.enumerated()), id: \.element.id) { index, history in
                    HStack(spacing: 12) {
                        // Timeline indicator
                        VStack(spacing: 0) {
                            Circle()
                                .fill(index == MockData.locationHistory.count - 1 ? AppColors.primary : Color.gray.opacity(0.5))
                                .frame(width: 8, height: 8)
                            
                            if index < MockData.locationHistory.count - 1 {
                                Rectangle()
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(width: 2, height: 20)
                            }
                        }
                        
                        HStack {
                            Text(history.time)
                                .font(AppFonts.regular(size: 13))
                                .foregroundColor(AppColors.textSecondary)
                                .frame(width: 70, alignment: .leading)
                            
                            Text(history.location)
                                .font(AppFonts.medium(size: 13))
                                .foregroundColor(AppColors.textPrimary)
                            
                            Spacer()
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
        }
        .padding(.top, 5)
    }
}

#Preview {
    DeviceDetailView(device: MockData.devices[0])
}
