import SwiftUI

struct DeviceDetectedView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    var onContinue: () -> Void
    var onBack: () -> Void
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            AppColors.primary.ignoresSafeArea()
            
            VStack(spacing: 0) {
                VStack(alignment: .leading, spacing: 0) {
                    HStack {
                        Button(action: onBack) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(AppColors.primary)
                                .padding(10)
                                .background(Color.white)
                                .clipShape(Circle())
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                    .padding(.bottom, 16)
                    
                    Text("Device Detected")
                        .font(AppFonts.bold(size: 24))
                        .foregroundColor(AppColors.primary)
                        .frame(maxWidth: .infinity)
                        .padding(.bottom, 24)
                }
                .background(Color.white)
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        VStack(alignment: .leading, spacing: 12) {
                            DeviceInfoRow(label: "Device ID:", value: "123455")
                            DeviceInfoRow(label: "Device Type:", value: "AirSeat")
                            DeviceInfoRow(label: "Last Check-In:", value: "3 days ago")
                        }
                        .padding()
                        .background(AppColors.backgroundSecondary)
                        .cornerRadius(16)
                        
                        VStack(spacing: 20) {
                            BalleriaTextField(
                                label: "Email",
                                placeholder: "Enter Your Email Address",
                                text: $email,
                                iconName: "envelope.fill"
                            )
                            
                            BalleriaTextField(
                                label: "Password",
                                placeholder: "Enter Your Password",
                                text: $password,
                                iconName: "eye.fill",
                                isSecure: true
                            )
                        }
                        
                        Spacer()
                            .frame(height: 20)
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                }
                .background(Color.white)
                
                VStack(spacing: 0) {
                    BalleriaButton(title: "Continue", style: .primary) {
                        onContinue()
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 20)
                    .padding(.bottom, 20)
                }
                .background(Color.white)
                .ignoresSafeArea(edges: .bottom)
            }
            .background(Color.white)
            .cornerRadius(40, corners: [.topLeft, .topRight])
        }
    }
}

struct DeviceInfoRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .font(AppFonts.medium(size: 14))
                .foregroundColor(AppColors.textPrimary)
            Text(value)
                .font(AppFonts.regular(size: 14))
                .foregroundColor(AppColors.textPrimary.opacity(0.7))
            Spacer()
        }
    }
}

#Preview {
    DeviceDetectedView(onContinue: {}, onBack: {})
}


