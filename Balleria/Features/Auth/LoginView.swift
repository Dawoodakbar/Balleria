import SwiftUI

struct LoginView: View {
    @ObservedObject var locManager = LocalizationManager.shared
    @State private var email = ""
    @State private var password = ""
    
    var onSignIn: () -> Void
    var onSignUp: () -> Void
    var onForgotPassword: () -> Void
    var onBack: () -> Void
    
    var body: some View {
        ZStack {
            // Background
            AppColors.primary.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header Area
                ZStack(alignment: .topLeading) {
                    VStack(alignment: .leading, spacing: 10) {
                        CustomBackButton(action: onBack)
                            .padding(.top, 10)
                        
                        Text("sign_in".localized(locManager.currentLanguage))
                            .font(AppFonts.bold(size: 32))
                            .foregroundColor(.white)
                            .padding(.top, 20)
                    }
                    .padding(.horizontal, 24)
                }
                .frame(height: 160)
                
                // Content Card
                ZStack {
                    AppColors.backgroundSecondary.ignoresSafeArea() // Light gray/white rounded bottom
                    
                    VStack(spacing: 0) {
                        BalleriaCard {
                            VStack(spacing: 24) {
                                BalleriaTextField(label: "Email", placeholder: "Enter Your Email Address", text: $email, iconName: "envelope.fill")
                                
                                VStack(alignment: .trailing, spacing: 8) {
                                    BalleriaTextField(label: "Password", placeholder: "Enter Your Password", text: $password, iconName: "eye.slash.fill", isSecure: true)
                                    
                                    Button(action: onForgotPassword) {
                                        Text("Forgot Password?")
                                            .font(AppFonts.medium(size: 14))
                                            .foregroundColor(AppColors.primary)
                                    }
                                }
                                
                                Button(action: onSignIn) {
                                    Text("Sign In")
                                        .font(AppFonts.semiBold(size: 16))
                                        .foregroundColor(.white)
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 54)
                                        .background(
                                            LinearGradient(
                                                colors: [AppColors.gradientStart, AppColors.gradientEnd],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                        .cornerRadius(27)
                                        .shadow(color: AppColors.gradientStart.opacity(0.3), radius: 10, x: 0, y: 5)
                                }
                                .padding(.top, 10)
                            }
                        }
                        .padding(.horizontal, 24)
                        .offset(y: -40)
                        
                        Spacer()
                        
                        HStack(spacing: 4) {
                            Text("Don't Have an Account?")
                                .font(AppFonts.regular(size: 14))
                                .foregroundColor(AppColors.textSecondary)
                            
                            Button(action: onSignUp) {
                                Text("Sign Up")
                                    .font(AppFonts.semiBold(size: 14))
                                    .foregroundColor(AppColors.primary)
                                    .underline()
                            }
                        }
                        .padding(.bottom, 40)
                    }
                }
            }
        }
    }
}

#Preview {
    LoginView(onSignIn: {}, onSignUp: {}, onForgotPassword: {}, onBack: {})
}
