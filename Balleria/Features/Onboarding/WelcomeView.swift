import SwiftUI

struct WelcomeView: View {
    @ObservedObject var locManager = LocalizationManager.shared
    var onLogin: () -> Void
    var onScan: () -> Void
    
    var body: some View {
        ZStack {
            // Background Image (Placeholder logic)
            Image("background")
                .resizable()
                .scaledToFit()
                .offset(y: -130)
          //  Color.white.ignoresSafeArea()
            
            // This represents the teal smoke / device image from design
//            VStack {
//                Spacer()
//                RoundedRectangle(cornerRadius: 30)
//                    .fill(
//                        LinearGradient(colors: [AppColors.accent.opacity(0.8), AppColors.accent.opacity(0.2)], startPoint: .top, endPoint: .bottom)
//                    )
//                    .frame(height: 400)
//                    
//            }
//            .ignoresSafeArea(edges: .bottom)
            
            VStack {
                
                Spacer()
                
                VStack(spacing: 14) {
                    
                    // TEXT BLOCK
                    VStack(alignment: .leading, spacing: 12) {
                        Text("welcome_title".localized(locManager.currentLanguage))
                            .font(AppFonts.bold(size: 24))
                            .foregroundColor(AppColors.textPrimary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        Text("welcome_subtitle".localized(locManager.currentLanguage))
                            .font(AppFonts.regular(size: 14))
                            .foregroundColor(AppColors.textSecondary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    
                    // BUTTON BLOCK
                    VStack(spacing: 8) {
                        BalleriaButton(
                            title: "login_email".localized(locManager.currentLanguage),
                            style: .primary,
                            action: onLogin
                        )
                        
                        BalleriaButton(
                            title: "scan_qr".localized(locManager.currentLanguage),
                            style: .secondary,
                            action: onScan
                        )
                    }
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
