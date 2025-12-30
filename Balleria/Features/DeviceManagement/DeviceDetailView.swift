import SwiftUI
import MapKit

struct DeviceDetailView: View {
    let device: Device
    @Environment(\.presentationMode) var presentationMode
    @State private var showReportIssue = false
    
    // Updated region for the map center
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 33.5207, longitude: -86.8101),
        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
    )
    
    var body: some View {
        VStack(spacing: 0) {
            // Custom Header
            PageHeader(
                title: "Device Detail",
                onBack: { presentationMode.wrappedValue.dismiss() }
            )
            
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // Theft Protection Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Theft Protection & Location Info")
                            .font(AppFonts.bold(size: 20))
                            .foregroundColor(AppColors.primary)
                        
                        HStack(spacing: 6) {
                            Text("Assigned Location:")
                                .font(AppFonts.semiBold(size: 16))
                                .foregroundColor(AppColors.primary)
                            
                            Text("Room \(device.room) - Floor \(device.floor)")
                                .font(AppFonts.regular(size: 16))
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    // Map View
                    ZStack {
                        Map(coordinateRegion: $region, annotationItems: [MapPin(coordinate: region.center)]) { pin in
                            MapAnnotation(coordinate: pin.coordinate) {
                                DeviceMapAnnotationView(deviceId: device.id)
                            }
                        }
                        .frame(height: 220)
                        .cornerRadius(10)
                    }
                    .padding(.horizontal, 20)
                    
                    // Location History Section
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("Location History")
                                .font(AppFonts.bold(size: 20))
                                .foregroundColor(AppColors.primary)
                            Image(systemName: "arrow.down")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(AppColors.primary)
                        }
                        
                        // History List
                        VStack(alignment: .leading, spacing: 12) {
                            ForEach(MockData.locationHistory) { history in
                                HistoryItemRow(time: history.time, location: history.location)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .padding(.top, 10)
            }
            
            // Action Buttons (Pinned to bottom)
            VStack(spacing: 12) {
                Button(action: {
                    // Mark as verified action
                }) {
                    Text("Mark As Verified")
                        .font(AppFonts.bold(size: 16))
                        .foregroundColor(AppColors.primary)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .overlay(
                            Capsule().stroke(AppColors.primary, lineWidth: 1.5)
                        )
                }
                
                Button(action: {
                    showReportIssue = true
                }) {
                    Text("Report Suspicious Activities")
                        .font(AppFonts.bold(size: 16))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(AppColors.primary)
                        .clipShape(Capsule())
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
        }
        .background(Color.white.ignoresSafeArea())
        .navigationBarHidden(true)
        .fullScreenCover(isPresented: $showReportIssue) {
            ReportIssueView(device: device)
        }
    }
}

// MARK: - Map Annotation View
struct DeviceMapAnnotationView: View {
    let deviceId: String
    
    var body: some View {
        VStack(spacing: 0) {
            // Callout Box
            VStack(alignment: .leading, spacing: 2) {
                Text(deviceId)
                    .font(.system(size: 14, weight: .bold))
                Text("Move at 11:30 Am")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
            .padding(8)
            .background(Color.white)
            .cornerRadius(4)
            .shadow(radius: 2)
            .offset(x: 50, y: 10)
            
            // Pin with radius
            ZStack {
                Circle()
                    .fill(Color.red.opacity(0.3))
                    .frame(width: 60, height: 60)
                
                Image(systemName: "mappin")
                    .font(.system(size: 30))
                    .foregroundColor(.red)
            }
        }
    }
}

// MARK: - History Item Row
struct HistoryItemRow: View {
    let time: String
    let location: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "clock")
                .foregroundColor(.gray)
                .font(.system(size: 18))
            
            Text(time)
                .font(.system(size: 16))
                .foregroundColor(.gray)
            
            Text(location)
                .font(.system(size: 16))
                .foregroundColor(.gray)
            
            Spacer()
        }
    }
}

// MARK: - Map Pin Model
struct MapPin: Identifiable {
    let id = UUID()
    let coordinate: CLLocationCoordinate2D
}

// MARK: - Rounded Corner Extension
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

#Preview {
    NavigationView {
        DeviceDetailView(device: MockData.devices[0])
    }
}
