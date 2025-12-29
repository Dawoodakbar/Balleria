import SwiftUI

// Language Switcher with Overlay Menu
struct LanguageSwitcher: View {
    @ObservedObject var locManager = LocalizationManager.shared
    @State private var showMenu = false
    
    let languages: [AppLanguage] = AppLanguage.allCases
    
    var body: some View {
        ZStack {
            // Main button
            Button(action: {
                withAnimation(.easeInOut(duration: 0.2)) {
                    showMenu.toggle()
                }
            }) {
                HStack(spacing: 8) {
                    Text(locManager.currentLanguage.flag)
                        .font(.system(size: 20))
                    Text(locManager.currentLanguage.name)
                        .font(AppFonts.medium(size: 14))
                        .foregroundColor(AppColors.primary)
                    Image(systemName: "chevron.down")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(AppColors.primary)
                        .rotationEffect(.degrees(showMenu ? 180 : 0))
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
            }
            
            // Dropdown menu overlay
            if showMenu {
                VStack(alignment: .leading, spacing: 0) {
                    ForEach(languages) { language in
                        Button(action: {
                            locManager.currentLanguage = language
                            withAnimation(.easeInOut(duration: 0.2)) {
                                showMenu = false
                            }
                        }) {
                            HStack(spacing: 12) {
                                Text(language.flag)
                                    .font(.system(size: 18))
                                Text(language.name)
                                    .font(AppFonts.medium(size: 14))
                                    .foregroundColor(AppColors.textPrimary)
                                Spacer()
                                if language == locManager.currentLanguage {
                                    Image(systemName: "checkmark")
                                        .font(.system(size: 12, weight: .semibold))
                                        .foregroundColor(AppColors.primary)
                                }
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(
                                language == locManager.currentLanguage
                                ? AppColors.secondary.opacity(0.1)
                                : Color.clear
                            )
                        }
                        
                        if language.rawValue != languages.last?.rawValue {
                            Divider()
                                .padding(.leading, 48)
                        }
                    }
                }
                .background(Color.white)
                .cornerRadius(12)
                .shadow(color: Color.black.opacity(0.12), radius: 12, x: 0, y: 4)
                .frame(width: 200)
                .offset(x: 0, y: 50)
                .zIndex(1000)
            }
        }
        .zIndex(showMenu ? 1000 : 1)
    }
}

#Preview {
    ZStack {
        AppColors.backgroundSecondary.ignoresSafeArea()
        LanguageSwitcher()
    }
}
