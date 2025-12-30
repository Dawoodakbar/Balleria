import SwiftUI

// MARK: - Forgot Password View
struct ForgotPasswordView: View {
    @ObservedObject var locManager = LocalizationManager.shared
    @State private var email = ""
    @State private var code = ""
    
    var onVerify: () -> Void
    var onResend: () -> Void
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
                                Text("Forgotten Password?")
                                    .font(AppFonts.semiBold(size: 22))
                                    .foregroundColor(AppColors.deep)
                                
                                Text("Enter your email, and we'll send you a\nverification code to reset your password")
                                    .font(AppFonts.regular(size: 14))
                                    .foregroundColor(AppColors.textSecondary)
                                    .multilineTextAlignment(.center)
                                    .lineSpacing(2)
                            }
                            .padding(.bottom, 32)
                            
                            // Email field
                            VStack(alignment: .leading, spacing: 12) {
                                BalleriaTextField(
                                    label: "Email",
                                    placeholder: "Enter Your Email Address",
                                    text: $email,
                                    iconName: "envelope.fill"
                                )
                                
                                VStack(spacing: 4) {
                                    Text("Didn't receive code?")
                                        .font(AppFonts.regular(size: 12))
                                        .foregroundColor(AppColors.textSecondary)
                                    
                                    Button(action: onResend) {
                                        Text("Resend Code")
                                            .font(AppFonts.semiBold(size: 12))
                                            .foregroundColor(AppColors.primary)
                                            .underline()
                                    }
                                }
                                .frame(maxWidth: .infinity, alignment: .trailing)
                            }
                            .padding(.horizontal, 24)
                            .padding(.bottom, 32)
                            
                            // PIN Code circles
                            HStack(spacing: 15) {
                                PinCircle(number: "5", isFilled: false)
                                PinCircle(number: "3", isFilled: false)
                                PinCircle(number: "2", isFilled: false)
                                PinCircle(number: "1", isFilled: true)
                            }
                            .padding(.bottom, 40)
                        }
                    }
                    
                    // Bottom button
                    VStack(spacing: 0) {
                        BalleriaButton(title: "Verify", style: .primary) {
                            onVerify()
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

// MARK: - Pin Circle Component
struct PinCircle: View {
    let number: String
    let isFilled: Bool
    
    var body: some View {
        ZStack {
            Circle()
                .fill(isFilled ? AppColors.inputBackground : Color.clear)
                .frame(width: 60, height: 60)
                .overlay(
                    Circle()
                        .stroke(isFilled ? AppColors.primary : AppColors.inputBorder, lineWidth: isFilled ? 2 : 1)
                )
            
            if !number.isEmpty {
                Text(number)
                    .font(AppFonts.semiBold(size: 20))
                    .foregroundColor(AppColors.textPrimary)
            }
        }
    }
}

#Preview {
    ForgotPasswordView(onVerify: {}, onResend: {}, onBack: {})
}
