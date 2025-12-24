import SwiftUI

struct ForgotPasswordView: View {
    @ObservedObject var locManager = LocalizationManager.shared
    @State private var email = ""
    @State private var code = ""
    
    var onVerify: () -> Void
    var onResend: () -> Void
    var onBack: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            // Header (Empty dark top as per design)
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
            
            // Content
            ZStack {
                AppColors.backgroundPrimary.cornerRadius(40, corners: [.topLeft, .topRight]).ignoresSafeArea(edges: .bottom)
                
                VStack(spacing: 30) {
                    VStack(spacing: 12) {
                        Text("Forgotten Password?")
                            .font(AppFonts.bold(size: 24))
                            .foregroundColor(AppColors.textPrimary)
                        
                        Text("Enter your email, and we'll send you a verification code to reset your password")
                            .font(AppFonts.regular(size: 14))
                            .foregroundColor(AppColors.textSecondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }
                    .padding(.top, 40)
                    
                    VStack(alignment: .trailing, spacing: 12) {
                        BalleriaTextField(label: "Email", placeholder: "Enter Your Email Address", text: $email, iconName: "envelope.fill")
                        
                        HStack {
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
                    }
                    .padding(.horizontal, 24)
                    
                    // Pin Code Placeholder
                    HStack(spacing: 15) {
                        ForEach(0..<4) { _ in
                            RoundedRectangle(cornerRadius: 30)
                                .stroke(AppColors.inputBorder, lineWidth: 1)
                                .frame(width: 50, height: 50)
                                .background(AppColors.inputBackground.clipShape(Circle()))
                        }
                    }
                    
                    Spacer()
                    
                    BalleriaButton(title: "Verify", style: .primary, action: onVerify)
                        .padding(.horizontal, 24)
                        .padding(.bottom, 40)
                }
            }
            .offset(y: -20)
        }
        .background(AppColors.primary.ignoresSafeArea())
    }
}

// Extension for Corner Radius
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape( RoundedCorner(radius: radius, corners: corners) )
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

#Preview {
    ForgotPasswordView(onVerify: {}, onResend: {}, onBack: {})
}
