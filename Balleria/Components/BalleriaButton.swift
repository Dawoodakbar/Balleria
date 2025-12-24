import SwiftUI

enum BalleriaButtonStyle {
    case primary
    case secondary
}

struct BalleriaButton: View {
    let title: String
    let style: BalleriaButtonStyle
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppFonts.semiBold(size: 16))
                .foregroundColor(style == .primary ? AppColors.textLight : AppColors.textPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: 54)
                .background(
                    RoundedRectangle(cornerRadius: 30)
                        .fill(style == .primary ? AppColors.primary : Color.clear)
                        .overlay(
                            RoundedRectangle(cornerRadius: 30)
                                .stroke(AppColors.primary, lineWidth: style == .secondary ? 1.5 : 0)
                        )
                )
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        BalleriaButton(title: "Login With Email", style: .primary) {}
        BalleriaButton(title: "Scan Device QR To Begin", style: .secondary) {}
    }
    .padding()
}
