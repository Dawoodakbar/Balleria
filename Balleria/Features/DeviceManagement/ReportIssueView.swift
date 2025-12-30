import SwiftUI

struct ReportIssueView: View {
    let device: Device
    @Environment(\.presentationMode) var presentationMode
    
    @State private var selectedIncident: IncidentType? = nil
    @State private var deviceInfo: String = ""
    @State private var location: String = ""
    @State private var description: String = ""
    @State private var notifyAdmin: Bool = true
    @State private var notifyTechnician: Bool = true
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            PageHeader(
                title: "Report Suspicious Activity",
                onBack: { presentationMode.wrappedValue.dismiss() }
            )
            .background(Color.white)
            
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 18) {
                    // Description Text
                    Text("Help us investigate by providing details about unusual device behavior or location changes")
                        .font(AppFonts.regular(size: 14))
                        .foregroundColor(.gray)
                        .lineSpacing(4)
                    
                    // Device Information
                    BalleriaSimpleTextField(
                        label: "Device Information",
                        placeholder: "Enter Device Info",
                        text: $deviceInfo
                    )
                    .onAppear {
                        // Pre-fill with device info
                        if deviceInfo.isEmpty {
                            deviceInfo = "\(device.name) \(device.id)"
                        }
                    }
                    
                    // Incident Type Dropdown
                    BalleriaDropdown(
                        label: "Incident Type",
                        placeholder: "Select Incident Type",
                        options: IncidentType.allCases,
                        selection: $selectedIncident,
                        displayString: { $0.rawValue }
                    )
                    
                    // Location of Suspicion
                    BalleriaSimpleTextField(
                        label: "Location Of Suspicion",
                        placeholder: "Enter Location",
                        text: $location
                    )
                    .onAppear {
                        // Pre-fill with device location
                        if location.isEmpty {
                            location = "Room \(device.room) - Floor \(device.floor)"
                        }
                    }
                    
                    // Description
                    BalleriaTextArea(
                        label: "Description",
                        placeholder: "Enter Text here....",
                        text: $description
                    )
                    
                    // Notification Checkboxes (Horizontal Layout)
                    HStack(spacing: 40) {
                        ToggleRow(isOn: $notifyAdmin, title: "Notify Admin")
                        ToggleRow(isOn: $notifyTechnician, title: "Notify Technician")
                    }
                    .padding(.vertical, 10)
                    
                    // Submit Button
                    Button(action: { 
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Text("Submit Report")
                            .font(AppFonts.bold(size: 16))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(AppColors.primary)
                            .clipShape(Capsule())
                    }
                    .padding(.top, 10)
                }
                .padding(20)
            }
        }
        .background(Color.white.ignoresSafeArea())
        .navigationBarHidden(true)
    }
}

// MARK: - Helper Subviews

struct ToggleRow: View {
    @Binding var isOn: Bool
    let title: String
    
    var body: some View {
        Button(action: { isOn.toggle() }) {
            HStack(spacing: 8) {
                Image(systemName: isOn ? "checkmark.square.fill" : "square")
                    .foregroundColor(isOn ? AppColors.primary : .gray)
                    .font(.system(size: 20))
                
                Text(title)
                    .font(AppFonts.medium(size: 14))
                    .foregroundColor(AppColors.primary)
            }
        }
    }
}

#Preview {
    NavigationView {
        ReportIssueView(device: MockData.devices[0])
    }
}
