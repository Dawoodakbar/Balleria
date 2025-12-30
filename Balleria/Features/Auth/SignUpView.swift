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
                    
                    Text("Sign Up Your\nAccount")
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
                                label: "User Name",
                                placeholder: "Enter Your Name",
                                text: $name,
                                iconName: "person.fill"
                            )
                            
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
                            
                            BalleriaTextField(
                                label: "Confirm Password",
                                placeholder: "Enter Your Password",
                                text: $confirmPassword,
                                iconName: "eye.fill",
                                isSecure: true
                            )
                        }
                        .padding(.horizontal, 24)
                        .padding(.top, 32)
                        .padding(.bottom, 24)
                    }
                    
                    // Bottom Section - Always visible
                    VStack(spacing: 16) {
                        BalleriaButton(title: "Sign Up", style: .primary) {
                            onSignUp()
                        }
                        .padding(.horizontal, 24)
                        
                        VStack(alignment: .trailing, spacing: 4) {
                            Text("Already have an account?")
                                .font(AppFonts.regular(size: 14))
                                .foregroundColor(AppColors.primary)
                            
                            Button(action: onSignIn) {
                                Text("Sign In")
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

// MARK: - TextField Component
struct BalleriaTextField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    var iconName: String? = nil
    var isSecure: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(label)
                .font(AppFonts.medium(size: 14))
                .foregroundColor(AppColors.textPrimary)
            
            HStack(spacing: 12) {
                if isSecure {
                    SecureField(placeholder, text: $text)
                        .font(AppFonts.regular(size: 14))
                        .foregroundColor(AppColors.textPrimary)
                } else {
                    TextField(placeholder, text: $text)
                        .font(AppFonts.regular(size: 14))
                        .foregroundColor(AppColors.textPrimary)
                }
                
                if let icon = iconName {
                    Image(systemName: icon)
                        .foregroundColor(AppColors.primary)
                        .font(.system(size: 16))
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 15)
            .background(AppColors.inputBackground)
            .clipShape(Capsule())
        }
    }
}

#Preview {
    SignUpView(onSignUp: {}, onSignIn: {}, onBack: {})
}
