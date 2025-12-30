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
        ZStack(alignment: .top) {
            // Blue background fills entire screen
            AppColors.primary
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header Section - Fixed height
                VStack(alignment: .leading, spacing: 0) {
                    Button(action: onBack) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                            .font(.system(size: 20, weight: .medium))
                    }
                    .padding(.top)
                    .padding(.bottom)
                    
                    Text("Sign In Your\nAccount")
                        .font(AppFonts.bold(size: 30))
                        .foregroundColor(.white)
                        .lineSpacing(4)
                        .padding(.bottom, 40)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 24)
                
                // White Content Card - Takes remaining space
                VStack(spacing: 0) {
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 20) {
                            BalleriaTextField(
                                label: "Email",
                                placeholder: "Enter Your Email Address",
                                text: $email,
                                iconName: "envelope.fill"
                            )
                            
                            VStack(alignment: .trailing, spacing: 8) {
                                BalleriaTextField(
                                    label: "Password",
                                    placeholder: "Enter Your Password",
                                    text: $password,
                                    iconName: "eye.fill",
                                    isSecure: true
                                )
                                
                                Button(action: onForgotPassword) {
                                    Text("Forgot Password?")
                                        .font(AppFonts.medium(size: 14))
                                        .foregroundColor(AppColors.primary)
                                }
                            }
                        }
                        .padding(.horizontal, 24)
                        .padding(.top, 32)
                        .padding(.bottom, 24)
                    }
                    
                    // Bottom Section - Always visible
                    VStack(spacing: 16) {
                        BalleriaButton(title: "Sign In", style: .primary) {
                            onSignIn()
                        }
                        .padding(.horizontal, 24)
                        
                        VStack(alignment: .trailing, spacing: 4) {
                            Text("Don't Have an Account?")
                                .font(AppFonts.regular(size: 14))
                                .foregroundColor(AppColors.primary)
                            
                            Button(action: onSignUp) {
                                Text("Sign Up")
                                    .font(AppFonts.semiBold(size: 14))
                                    .foregroundColor(AppColors.primary)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .padding(.horizontal, 24)
                        .padding(.bottom, 30)
                    }
                    .background(Color.white)
                }
                .background(Color.white)
                .cornerRadius(40, corners: [.topLeft, .topRight])
            }
            .ignoresSafeArea(edges: .bottom)
        }
    }
}

#Preview {
    LoginView(onSignIn: {}, onSignUp: {}, onForgotPassword: {}, onBack: {})
}
