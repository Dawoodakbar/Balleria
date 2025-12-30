import SwiftUI

struct ResetPasswordView: View {
    @State private var password = ""
    @State private var confirmPassword = ""
    
    var onSave: () -> Void
    var onBack: () -> Void
    
    var body: some View {
        ZStack(alignment: .top) {
            // Small blue bar at top
            AppColors.primary
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Thin blue header space
                Color.clear
                    .frame(height: 30)
                
                // White Content Card
                VStack(spacing: 0) {
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 0) {
                            // Back button at top of white card
                            HStack {
                                Button(action: onBack) {
                                    Image(systemName: "chevron.left")
                                        .foregroundColor(AppColors.primary)
                                        .font(.system(size: 20, weight: .medium))
                                }
                                Spacer()
                            }
                            .padding(.horizontal, 24)
                            .padding(.top, 24)
                            .padding(.bottom, 32)
                            
                            // Title and subtitle
                            VStack(spacing: 12) {
                                Text("Reset Password?")
                                    .font(AppFonts.semiBold(size: 22))
                                    .foregroundColor(AppColors.deep)
                                
                                Text("Enter a new password that you'll remember")
                                    .font(AppFonts.regular(size: 14))
                                    .foregroundColor(AppColors.textSecondary)
                                    .multilineTextAlignment(.center)
                            }
                            .padding(.bottom, 32)
                            
                            // Password fields
                            VStack(spacing: 20) {
                                BalleriaTextField(
                                    label: "New Password",
                                    placeholder: "Enter Your Password",
                                    text: $password,
                                    iconName: "eye.fill",
                                    isSecure: true
                                )
                                
                                BalleriaTextField(
                                    label: "Confirm New Password",
                                    placeholder: "Re-enter Your Password",
                                    text: $confirmPassword,
                                    iconName: "eye.slash.fill",
                                    isSecure: true
                                )
                            }
                            .padding(.horizontal, 24)
                            .padding(.bottom, 40)
                        }
                    }
                    
                    // Bottom button
                    VStack(spacing: 0) {
                        BalleriaButton(title: "Save Password", style: .primary) {
                            onSave()
                        }
                        .padding(.horizontal, 24)
                        .padding(.bottom, 40)
                    }
                }
                .background(Color.white)
                .cornerRadius(40, corners: [.topLeft, .topRight])
            }
            .ignoresSafeArea(edges: .bottom)
        }
    }
}


#Preview {
    ResetPasswordView(onSave: {}, onBack: {})
}
