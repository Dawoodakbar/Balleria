import SwiftUI

struct ResetPasswordView: View {
    @State private var password = ""
    @State private var confirmPassword = ""
    var onSave: () -> Void
    var onBack: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            ZStack(alignment: .topLeading) {
                AppColors.primary.ignoresSafeArea()
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.white)
                }
                .padding(.top, 20)
                .padding(.horizontal, 24)
            }
            .frame(height: 100)
            
            ZStack {
                AppColors.backgroundPrimary.cornerRadius(40, corners: [.topLeft, .topRight]).ignoresSafeArea(edges: .bottom)
                
                VStack(spacing: 30) {
                    VStack(spacing: 12) {
                        Text("Reset Password?")
                            .font(AppFonts.bold(size: 24))
                            .foregroundColor(AppColors.textPrimary)
                        
                        Text("Enter a new password that you'll remember")
                            .font(AppFonts.regular(size: 14))
                            .foregroundColor(AppColors.textSecondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 40)
                    
                    VStack(spacing: 24) {
                        BalleriaTextField(label: "New Password", placeholder: "Enter Your Password", text: $password, iconName: "eye.slash.fill", isSecure: true)
                        
                        BalleriaTextField(label: "Confirm New Password", placeholder: "Re-enter Your Password", text: $confirmPassword, iconName: "eye.slash.fill", isSecure: true)
                    }
                    .padding(.horizontal, 24)
                    
                    Spacer()
                    
                    BalleriaButton(title: "Save", style: .primary, action: onSave)
                        .padding(.horizontal, 24)
                        .padding(.bottom, 40)
                }
            }
            .offset(y: -20)
        }
        .background(AppColors.primary.ignoresSafeArea())
    }
}

#Preview {
    ResetPasswordView(onSave: {}, onBack: {})
}
