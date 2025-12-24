import SwiftUI

struct WelcomeView: View {
    @ObservedObject var locManager = LocalizationManager.shared
    var onLogin: () -> Void
    var onScan: () -> Void
    
    var body: some View {
        ZStack {
            // Background Image (Placeholder logic)
            Color.white.ignoresSafeArea()
            
            // This represents the teal smoke / device image from design
            VStack {
                Spacer()
                RoundedRectangle(cornerRadius: 30)
                    .fill(
                        LinearGradient(colors: [AppColors.accent.opacity(0.8), AppColors.accent.opacity(0.2)], startPoint: .top, endPoint: .bottom)
                    )
                    .frame(height: 400)
                    .overlay(
                        Text("Image Placeholder")
                            .foregroundColor(.white)
                    )
            }
            .ignoresSafeArea(edges: .bottom)
            
            VStack(spacing: 30) {
                HStack {
                    Spacer()
                    LanguageSwitcher()
                }
                .padding(.top, 10)
                
                Spacer()
                
                VStack(spacing: 12) {
                    Text("welcome_title".localized(locManager.currentLanguage))
                        .font(AppFonts.bold(size: 28))
                        .foregroundColor(AppColors.textPrimary)
                        .multilineTextAlignment(.center)
                    
                    Text("welcome_subtitle".localized(locManager.currentLanguage))
                        .font(AppFonts.regular(size: 16))
                        .foregroundColor(AppColors.textSecondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.horizontal, 40)
                
                VStack(spacing: 16) {
                    BalleriaButton(title: "login_email".localized(locManager.currentLanguage), style: .primary, action: onLogin)
                    
                    BalleriaButton(title: "scan_qr".localized(locManager.currentLanguage), style: .secondary, action: onScan)
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
    }
}

#Preview {
    WelcomeView(onLogin: {}, onScan: {})
}
