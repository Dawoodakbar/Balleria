import SwiftUI

struct BalleriaCard<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .padding(24)
            .background(AppColors.backgroundPrimary)
            .cornerRadius(24)
            .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 5)
    }
}

#Preview {
    ZStack {
        AppColors.backgroundSecondary.ignoresSafeArea()
        BalleriaCard {
            Text("This is a reusable card container")
                .foregroundColor(AppColors.textPrimary)
        }
    }
}
