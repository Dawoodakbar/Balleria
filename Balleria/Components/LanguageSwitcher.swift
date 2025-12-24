import SwiftUI

struct LanguageSwitcher: View {
    @ObservedObject var locManager = LocalizationManager.shared
    
    var body: some View {
        Menu {
            ForEach(AppLanguage.allCases) { lang in
                Button(action: {
                    locManager.currentLanguage = lang
                }) {
                    HStack {
                        Text(lang.flag)
                        Text(lang.name)
                    }
                }
            }
        } label: {
            HStack(spacing: 8) {
                Text(locManager.currentLanguage.flag)
                Text(locManager.currentLanguage.name)
                    .font(AppFonts.medium(size: 14))
                Image(systemName: "chevron.down")
                    .font(.system(size: 12))
            }
            .foregroundColor(AppColors.textPrimary)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.white.opacity(0.8))
            .cornerRadius(20)
            .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
        }
    }
}

#Preview {
    ZStack {
        AppColors.backgroundSecondary.ignoresSafeArea()
        LanguageSwitcher()
    }
}
