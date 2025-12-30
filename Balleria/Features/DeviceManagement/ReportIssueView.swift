import SwiftUI

struct ReportIssueView: View {
    let device: Device
    @Environment(\.presentationMode) var presentationMode
    
    @State private var selectedIncident: String = "Select Incident Type"
    @State private var showIncidentMenu = true
    @State private var deviceInfo: String = ""
    @State private var location: String = ""
    @State private var description: String = ""
    @State private var notifyAdmin: Bool = true
    @State private var notifyTechnician: Bool = true
    
    var body: some View {
        VStack(spacing: 0) {
            // 1. Header
            HStack {
                Button(action: { presentationMode.wrappedValue.dismiss() }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(AppColors.primary)
                }
                Spacer()
                Text("Report Suspicious Activity")
                    .font(AppFonts.bold(size: 18))
                    .foregroundColor(AppColors.primary)
                Spacer()
                // Invisible spacer for balance
                Image(systemName: "chevron.left").opacity(0)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(Color.white)
            
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    // Description Text
                    Text("Help us investigate by providing details about unusual device behavior or location changes")
                        .font(AppFonts.regular(size: 14))
                        .foregroundColor(.gray)
                        .lineSpacing(4)
                    
                    // Device Information
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Device Information")
                            .font(AppFonts.bold(size: 14))
                            .foregroundColor(AppColors.primary)
                        TextField("Enter Device Info", text: $deviceInfo)
                            .padding(8)
                            .background(Color.white)
                            .clipShape(.capsule)
                            .overlay(RoundedRectangle(cornerRadius: 15).stroke(Color.gray.opacity(0.2), lineWidth: 1))
                    }
                    
                    // Incident Type (Dropdown style)
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Incident Type")
                            .font(AppFonts.bold(size: 14))
                            .foregroundColor(AppColors.primary)
                        
                        VStack(spacing: 0) {
                            Button(action: { showIncidentMenu.toggle() }) {
                                HStack {
                                    Text(selectedIncident)
                                        .foregroundColor(selectedIncident == "Select Incident Type" ? .gray : AppColors.primary)
                                    Spacer()
                                    Image(systemName: "chevron.down")
                                        .foregroundColor(.gray)
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(showIncidentMenu ? 0 : 15, corners: [.topLeft, .topRight])
                                .cornerRadius(15, corners: [.bottomLeft, .bottomRight])
                                .overlay(RoundedRectangle(cornerRadius: 15).stroke(Color.gray.opacity(0.2), lineWidth: 1))
                            }
                            
                            if showIncidentMenu {
                                VStack(alignment: .leading, spacing: 0) {
                                    IncidentOptionRow(title: "Device Moved", isSelected: false) { selectedIncident = "Device Moved"; showIncidentMenu = false }
                                    Divider()
                                    IncidentOptionRow(title: "Unexpected Location", isSelected: false) { selectedIncident = "Unexpected Location"; showIncidentMenu = false }
                                    Divider()
                                    IncidentOptionRow(title: "Device Missing", isSelected: true) { selectedIncident = "Device Missing"; showIncidentMenu = false }
                                    Divider()
                                    IncidentOptionRow(title: "Other", isSelected: false) { selectedIncident = "Other"; showIncidentMenu = false }
                                }
                                .background(Color.white)
                                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.2), lineWidth: 1))
                                .padding(.top, -5) // Snap to the button above
                            }
                        }
                    }
                    
                    // Location of Suspicion
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Location Of Suspicion")
                            .font(AppFonts.bold(size: 14))
                            .foregroundColor(AppColors.primary)
                        TextField("Enter Location", text: $location)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(15)
                            .overlay(RoundedRectangle(cornerRadius: 15).stroke(Color.gray.opacity(0.2), lineWidth: 1))
                    }
                    
                    // Description
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Description")
                            .font(AppFonts.bold(size: 14))
                            .foregroundColor(AppColors.primary)
                        TextEditor(text: $description)
                            .frame(height: 100)
                            .padding(8)
                            .background(Color.white)
                            .cornerRadius(15)
                            .overlay(RoundedRectangle(cornerRadius: 15).stroke(Color.gray.opacity(0.2), lineWidth: 1))
                            .overlay(
                                Group {
                                    if description.isEmpty {
                                        Text("Enter Text here....")
                                            .foregroundColor(.gray.opacity(0.5))
                                            .padding(.leading, 15)
                                            .padding(.top, 15)
                                    }
                                }, alignment: .topLeading
                            )
                    }
                    
                    // Notification Checkboxes (Horizontal Layout)
                    HStack(spacing: 40) {
                        ToggleRow(isOn: $notifyAdmin, title: "Notify Admin")
                        ToggleRow(isOn: $notifyTechnician, title: "Notify Technician")
                    }
                    .padding(.vertical, 10)
                    
                    // Submit Button
                    Button(action: { /* Submit logic */ }) {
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

struct IncidentOptionRow: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .font(AppFonts.regular(size: 14))
                    .foregroundColor(AppColors.primary)
                Spacer()
                if isSelected {
                    Image(systemName: "checkmark")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(AppColors.primary)
                }
            }
            .padding()
            .background(isSelected ? Color.gray.opacity(0.1) : Color.white)
        }
    }
}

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
