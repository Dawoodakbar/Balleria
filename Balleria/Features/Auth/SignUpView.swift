import SwiftUI

struct SignUpView: View {
    @ObservedObject var locManager = LocalizationManager.shared
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    
    var onSignUp: () -> Void
    var onSignIn: () -> Void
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
                    
                    Text("sign_up".localized(locManager.currentLanguage))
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
                    ScrollView(showsIndicators: false) {
                        BalleriaCard {
                            VStack(spacing: 20) {
                                BalleriaTextField(label: "User Name", placeholder: "Enter Your Name", text: $name, iconName: "person.fill")
                                
                                BalleriaTextField(label: "Email", placeholder: "Enter Your Email Address", text: $email, iconName: "envelope.fill")
                                
                                BalleriaTextField(label: "Password", placeholder: "Enter Your Password", text: $password, iconName: "eye.slash.fill", isSecure: true)
                                
                                BalleriaTextField(label: "Confirm Password", placeholder: "Enter Your Password", text: $confirmPassword, iconName: "eye.slash.fill", isSecure: true)
                                
                                BalleriaButton(title: "Sign Up", style: .primary, action: onSignUp)
                                    .padding(.top, 10)
                            }
                        }
                        .padding(.horizontal, 24)
                        .padding(.top, 40) // Manual adjustment for scroll
                    }
                    .offset(y: -80)
                    
                    Spacer()
                    
                    HStack(spacing: 4) {
                        Text("Already have an account?")
                            .font(AppFonts.regular(size: 14))
                            .foregroundColor(AppColors.textSecondary)
                        
                        Button(action: onSignIn) {
                            Text("Sign In")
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
    SignUpView(onSignUp: {}, onSignIn: {}, onBack: {})
}
