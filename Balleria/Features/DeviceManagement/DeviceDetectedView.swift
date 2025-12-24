import SwiftUI

struct DeviceDetectedView: View {
    @State private var email = ""
    @State private var password = ""
    var onContinue: () -> Void
    var onBack: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            HeaderView(title: "Device Detected", onBack: onBack)
            
            ZStack {
                AppColors.backgroundSecondary.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    BalleriaCard {
                        VStack(spacing: 20) {
                            // Info Row
                            VStack(alignment: .leading, spacing: 12) {
                                InfoRow(label: "Device ID:", value: "123456")
                                InfoRow(label: "Device Type:", value: "AirBeat")
                                InfoRow(label: "Last Check-In:", value: "3 days ago")
                            }
                            .padding()
                            .background(AppColors.inputBackground)
                            .cornerRadius(12)
                            
                            BalleriaTextField(label: "Email", placeholder: "Enter Your Email Address", text: $email, iconName: "envelope.fill")
                            
                            BalleriaTextField(label: "Password", placeholder: "Enter Your Password", text: $password, iconName: "eye.slash.fill", isSecure: true)
                            
                            BalleriaButton(title: "Continue", style: .primary, action: onContinue)
                                .padding(.top, 10)
                        }
                    }
                    .padding(.horizontal, 24)
                    .offset(y: -40)
                    
                    Spacer()
                }
            }
        }
        .background(AppColors.primary.ignoresSafeArea())
    }
}

struct HeaderView: View {
    let title: String
    let onBack: () -> Void
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            AppColors.primary.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 10) {
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(AppColors.primary) // Design shows it on white circle
                        .padding(10)
                        .background(Color.white)
                        .clipShape(Circle())
                }
                .padding(.top, 20)
                
                Text(title)
                    .font(AppFonts.bold(size: 24))
                    .foregroundColor(AppColors.textPrimary) // Design has it in white area
                    .frame(maxWidth: .infinity)
                    .multilineTextAlignment(.center)
                    .offset(y: 40)
            }
            .padding(.horizontal, 24)
            
            // White rounded top
            VStack {
                Spacer()
                AppColors.backgroundSecondary
                    .frame(height: 100)
                    .cornerRadius(40, corners: [.topLeft, .topRight])
            }
        }
        .frame(height: 200)
    }
}

struct InfoRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .font(AppFonts.medium(size: 14))
                .foregroundColor(AppColors.textSecondary)
            Spacer()
            Text(value)
                .font(AppFonts.semiBold(size: 14))
                .foregroundColor(AppColors.textPrimary)
        }
    }
}

#Preview {
    DeviceDetectedView(onContinue: {}, onBack: {})
}
