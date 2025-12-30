import SwiftUI
import MapKit

struct DeviceDetailView: View {
    let device: Device
    @Environment(\.presentationMode) var presentationMode
    
    // Updated region for the map center
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 33.5207, longitude: -86.8101),
        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
    )
    
    var body: some View {
        VStack(spacing: 0) {
            // 1. Custom Header
            HStack {
                Button(action: { presentationMode.wrappedValue.dismiss() }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(AppColors.primary) // Navy Blue
                }
                
                Spacer()
                
                Text("Device Detail")
                    .font(AppFonts.bold(size: 20))
                    .foregroundColor(AppColors.primary)
                
                Spacer()
                
                // Invisible spacer to balance the back button
                Image(systemName: "chevron.left").opacity(0)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 15)
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // 2. Theft Protection Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Theft Protection & Location Info")
                            .font(AppFonts.bold(size: 20))
                            .foregroundColor(AppColors.primary)
                        
                        HStack(spacing: 6) {
                            Text("Assigned Location:")
                                .font(AppFonts.semiBold(size: 16))
                                .foregroundColor(AppColors.primary)
                            
                            Text("Room 102 - Floor 01")
                                .font(AppFonts.regular(size: 16))
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    // 3. Map View
                    ZStack {
                        Map(coordinateRegion: $region, annotationItems: [MapPin(coordinate: region.center)]) { pin in
                            MapAnnotation(coordinate: pin.coordinate) {
                                MapAnnotationView()
                            }
                        }
                        .frame(height: 220)
                        .cornerRadius(10)
                    }
                    .padding(.horizontal, 20)
                    
                    // 4. Location History Section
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
                            HistoryItemRow(time: "11:00 AM", location: "Lobby exit")
                            HistoryItemRow(time: "11:00 AM", location: "Hallway A")
                            HistoryItemRow(time: "11:00 AM", location: "Room 102 (Assigned)")
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .padding(.top, 10)
            }
            
            // 5. Action Buttons (Pinned to bottom)
            VStack(spacing: 12) {
                Button(action: {}) {
                    Text("Mark As Verified")
                        .font(AppFonts.bold(size: 16))
                        .foregroundColor(AppColors.primary)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .overlay(
                            Capsule().stroke(AppColors.primary, lineWidth: 1.5)
                        )
                }
                
                Button(action: {}) {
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
    }
}

// MARK: - Subviews

struct MapAnnotationView: View {
    var body: some View {
        VStack(spacing: 0) {
            // Callout Box
            VStack(alignment: .leading, spacing: 2) {
                Text("#S12098")
                    .font(.system(size: 14, weight: .bold))
                Text("Move at 11:30 Am")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
            .padding(8)
            .background(Color.white)
            .cornerRadius(4)
            .shadow(radius: 2)
            .offset(x: 50, y: 10) // Offset to the side of the pin
            
            Image(systemName: "mappin")
                .font(.system(size: 30))
                .foregroundColor(.red)
        }
    }
}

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
// MARK: - Device Detail Header
struct DeviceDetailHeader: View {
    var onBack: () -> Void
    
    var body: some View {
        HStack {
            Button(action: onBack) {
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
            
            Spacer().frame(width: 44)
        }
    }
}

// MARK: - Theft Protection Card
struct TheftProtectionCard: View {
    let device: Device
    @Binding var region: MKCoordinateRegion
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Theft Protection & Location Info")
                .font(AppFonts.bold(size: 18))
                .foregroundColor(AppColors.primary)
            
            HStack(spacing: 4) {
                Text("Assigned Location:")
                    .font(AppFonts.semiBold(size: 14))
                    .foregroundColor(AppColors.textSecondary)
                Text("Room \(device.room) - Floor \(device.floor)")
                    .font(AppFonts.bold(size: 14))
                    .foregroundColor(AppColors.primary)
            }
            
            // Map with Pin
            ZStack {
                Map(coordinateRegion: $region, annotationItems: [MapPin(coordinate: region.center)]) { pin in
                    MapAnnotation(coordinate: pin.coordinate) {
                        VStack(spacing: 0) {
                            Circle()
                                .fill(AppColors.error.opacity(0.3))
                                .frame(width: 60, height: 60)
                            
                            Image(systemName: "mappin.circle.fill")
                                .font(.system(size: 40))
                                .foregroundColor(AppColors.error)
                                .offset(y: -30)
                        }
                    }
                }
                .frame(height: 180)
                .cornerRadius(15)
                
                // Device ID Overlay
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        VStack(alignment: .trailing, spacing: 2) {
                            Text("#S12098")
                                .font(AppFonts.bold(size: 16))
                                .foregroundColor(AppColors.textPrimary)
                            Text("Move at 11:30 Am")
                                .font(AppFonts.regular(size: 12))
                                .foregroundColor(AppColors.textSecondary)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color.white.opacity(0.95))
                        .cornerRadius(8)
                        .padding(12)
                    }
                }
            }
            
            // Location History
            LocationHistoryView()
        }
        .padding(20)
        .background(Color.white)
        .cornerRadius(20)
        .padding(.horizontal, 20)
    }
}

struct MapPin: Identifiable {
    let id = UUID()
    let coordinate: CLLocationCoordinate2D
}

// MARK: - Location History View
struct LocationHistoryView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Location History")
                    .font(AppFonts.bold(size: 16))
                    .foregroundColor(AppColors.primary)
                Image(systemName: "chevron.down")
                    .font(.system(size: 12))
                    .foregroundColor(AppColors.primary)
            }
            
            VStack(spacing: 0) {
                ForEach(Array(MockData.locationHistory.enumerated()), id: \.element.id) { index, history in
                    HStack(alignment: .top, spacing: 12) {
                        // Timeline
                        VStack(spacing: 0) {
                            Circle()
                                .fill(index == 0 ? AppColors.primary : Color.gray.opacity(0.5))
                                .frame(width: 8, height: 8)
                            
                            if index < MockData.locationHistory.count - 1 {
                                Rectangle()
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(width: 2)
                                    .frame(minHeight: 30)
                            }
                        }
                        
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Image(systemName: "clock")
                                    .font(.system(size: 12))
                                    .foregroundColor(AppColors.textSecondary)
                                Text(history.time)
                                    .font(AppFonts.regular(size: 13))
                                    .foregroundColor(AppColors.textSecondary)
                            }
                            
                            Text(history.location)
                                .font(AppFonts.medium(size: 13))
                                .foregroundColor(AppColors.textPrimary)
                        }
                        
                        Spacer()
                    }
                    .padding(.vertical, index == 0 ? 0 : 4)
                }
            }
        }
        .padding(.top, 8)
    }
}

// Rounded corner extension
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
