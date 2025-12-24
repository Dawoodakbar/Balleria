import SwiftUI

struct ReportSuspiciousActivityView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var selectedDevice = ""
    @State private var selectedIncident: IncidentType = .deviceMoved
    @State private var deviceMoved: Bool = true
    @State private var unexpectedLocation: Bool = false
    @State private var location: String = ""
    @State private var description: String = ""
    @State private var notifyAdmin: Bool = true
    @State private var notifyTechnician: Bool = true
    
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
                
                Text("Report Suspicious Activity")
                    .font(AppFonts.bold(size: 18))
                    .foregroundColor(AppColors.primary)
                
                Spacer()
                
                Spacer().frame(width: 40)
            }
            .padding()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Description text
                    Text("Help us investigate by providing details about unusual device behavior or location changes")
                        .font(AppFonts.regular(size: 14))
                        .foregroundColor(AppColors.textSecondary)
                        .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 20) {
                        // Select Device
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Select Device")
                                .font(AppFonts.bold(size: 14))
                                .foregroundColor(AppColors.textPrimary)
                            
                            Menu {
                                ForEach(MockData.devices) { device in
                                    Button("\(device.name) \(device.id)") {
                                        selectedDevice = "\(device.name) \(device.id)"
                                    }
                                }
                            } label: {
                                HStack {
                                    Text(selectedDevice.isEmpty ? "Select a device" : selectedDevice)
                                        .font(AppFonts.regular(size: 14))
                                        .foregroundColor(selectedDevice.isEmpty ? .gray : .black)
                                    Spacer()
                                    Image(systemName: "chevron.down")
                                        .font(.system(size: 12))
                                        .foregroundColor(.gray)
                                }
                                .padding()
                                .background(AppColors.backgroundSecondary)
                                .cornerRadius(10)
                            }
                        }
                        
                        // Incident Type
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Incident Type")
                                .font(AppFonts.bold(size: 14))
                                .foregroundColor(AppColors.textPrimary)
                            
                            Menu {
                                ForEach(IncidentType.allCases, id: \.self) { type in
                                    Button(type.rawValue) {
                                        selectedIncident = type
                                    }
                                }
                            } label: {
                                HStack {
                                    Text(selectedIncident.rawValue)
                                        .font(AppFonts.regular(size: 14))
                                        .foregroundColor(.black)
                                    Spacer()
                                    Image(systemName: "chevron.down")
                                        .font(.system(size: 12))
                                        .foregroundColor(.gray)
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(10)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                                )
                            }
                        }
                        
                        // Device Moved Options
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Device Moved")
                                .font(AppFonts.bold(size: 14))
                                .foregroundColor(AppColors.textPrimary)
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Toggle(isOn: $deviceMoved) {
                                    Text("Device Moved")
                                        .font(AppFonts.regular(size: 14))
                                }
                                .toggleStyle(CheckboxToggleStyle())
                                
                                Toggle(isOn: $unexpectedLocation) {
                                    Text("Unexpected Location")
                                        .font(AppFonts.regular(size: 14))
                                }
                                .toggleStyle(CheckboxToggleStyle())
                            }
                        }
                        
                        // Location Of Suspicion
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Location Of Suspicion")
                                .font(AppFonts.bold(size: 14))
                                .foregroundColor(AppColors.textPrimary)
                            
                            TextField("Enter Location", text: $location)
                                .font(AppFonts.regular(size: 14))
                                .padding()
                                .background(Color.white)
                                .cornerRadius(10)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                                )
                        }
                        
                        // Description
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Description")
                                .font(AppFonts.bold(size: 14))
                                .foregroundColor(AppColors.textPrimary)
                            
                            ZStack(alignment: .topLeading) {
                                TextEditor(text: $description)
                                    .font(AppFonts.regular(size: 14))
                                    .frame(height: 100)
                                    .padding(8)
                                    .background(Color.white)
                                    .cornerRadius(10)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                                    )
                                
                                if description.isEmpty {
                                    Text("Enter description...")
                                        .font(AppFonts.regular(size: 14))
                                        .foregroundColor(Color.gray.opacity(0.5))
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 16)
                                        .allowsHitTesting(false)
                                }
                            }
                        }
                        
                        // Notify Options
                        HStack(spacing: 30) {
                            Toggle(isOn: $notifyAdmin) {
                                Text("Notify Admin")
                                    .font(AppFonts.semiBold(size: 14))
                            }
                            .toggleStyle(CheckboxToggleStyle())
                            
                            Toggle(isOn: $notifyTechnician) {
                                Text("Notify Technician")
                                    .font(AppFonts.semiBold(size: 14))
                            }
                            .toggleStyle(CheckboxToggleStyle())
                        }
                        .padding(.top, 10)
                    }
                    .padding(.horizontal)
                    
                    // Submit Button
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Text("Submit Report")
                            .font(AppFonts.bold(size: 16))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 55)
                            .background(AppColors.primary)
                            .cornerRadius(27.5)
                    }
                    .padding(.horizontal)
                    .padding(.top, 20)
                    .padding(.bottom, 30)
                }
            }
        }
        .navigationBarHidden(true)
        .background(AppColors.backgroundSecondary.ignoresSafeArea())
    }
}

#Preview {
    ReportSuspiciousActivityView()
}
