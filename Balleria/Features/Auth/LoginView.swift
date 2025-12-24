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
        VStack(spacing: 0) {
            // Header
            ZStack(alignment: .topLeading) {
                AppColors.primary.ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 10) {
                    Button(action: onBack) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                    }
                    .padding(.top, 20)
                    
                    Text("sign_in".localized(locManager.currentLanguage))
                        .font(AppFonts.bold(size: 32))
                        .foregroundColor(.white)
                        .padding(.top, 20)
                }
                .padding(.horizontal, 24)
            }
            .frame(height: 180)
            
            // Content
            ZStack {
                AppColors.backgroundSecondary.ignoresSafeArea()
                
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
                            
                            BalleriaButton(title: "Sign In", style: .primary, action: onSignIn)
                                .padding(.top, 20)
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
                    .padding(.bottom, 30)
                }
            }
        }
        .background(AppColors.primary.ignoresSafeArea())
    }
}

#Preview {
    LoginView(onSignIn: {}, onSignUp: {}, onForgotPassword: {}, onBack: {})
}
