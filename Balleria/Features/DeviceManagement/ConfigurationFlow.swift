import SwiftUI

struct ConfigurationView: View {
    var onFinish: () -> Void
    var onBack: () -> Void
    @State private var isAnimating = false
    @State private var connectionProgress: CGFloat = 0
    
    var body: some View {
        VStack(spacing: 0) {
            HeaderView(title: "Initial Configuration", onBack: onBack)
            
            ZStack {
                AppColors.backgroundSecondary.ignoresSafeArea()
                
                VStack(spacing: 40) {
                    Spacer()
                    
                    // Loading Animation
                    ZStack {
                        // Background circle
                        Circle()
                            .stroke(AppColors.primary.opacity(0.1), lineWidth: 8)
                            .frame(width: 120, height: 120)
                        
                        // Animated dots
                        ForEach(0..<8, id: \.self) { index in
                            Circle()
                                .fill(AppColors.primary)
                                .frame(width: 14, height: 14)
                                .offset(y: -52)
                                .rotationEffect(.degrees(Double(index) * 45))
                                .opacity(dotOpacity(for: index))
                        }
                    }
                    .rotationEffect(.degrees(isAnimating ? 360 : 0))
                    .animation(
                        Animation.linear(duration: 1.5)
                            .repeatForever(autoreverses: false),
                        value: isAnimating
                    )
                    
                    Text("Connecting To Device")
                        .font(AppFonts.semiBold(size: 18))
                        .foregroundColor(AppColors.primary)
                    
                    Spacer()
                    
                    // Simulate connection completion
                    Button(action: onFinish) {
                        Text("Skip (Demo)")
                            .font(AppFonts.regular(size: 14))
                            .foregroundColor(AppColors.primary.opacity(0.5))
                    }
                    .padding(.bottom, 50)
                }
            }
        }
        .background(AppColors.primary.ignoresSafeArea())
        .onAppear {
            isAnimating = true
            // Auto-complete after 3 seconds for demo
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                onFinish()
            }
        }
    }
    
    private func dotOpacity(for index: Int) -> Double {
        let baseOpacity = 1.0 - (Double(index) * 0.1)
        return max(0.2, baseOpacity)
    }
}

// MARK: - Success View
struct SuccessView: View {
    var onDone: () -> Void
    @State private var showCheckmark = false
    
    var body: some View {
        ZStack {
            // Blurred background
            Color.black.opacity(0.5)
                .ignoresSafeArea()
            
            VStack {
                VStack(spacing: 24) {
                    // Close button
                    HStack {
                        Spacer()
                        Button(action: onDone) {
                            Image(systemName: "xmark")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(AppColors.textSecondary)
                        }
                    }
                    
                    Text("Device Successfully Added")
                        .font(AppFonts.bold(size: 18))
                        .foregroundColor(AppColors.textPrimary)
                        .multilineTextAlignment(.center)
                    
                    // Success checkmark
                    ZStack {
                        Circle()
                            .fill(AppColors.success.opacity(0.1))
                            .frame(width: 80, height: 80)
                        
                        Image(systemName: "checkmark")
                            .font(.system(size: 35, weight: .bold))
                            .foregroundColor(AppColors.success)
                            .scaleEffect(showCheckmark ? 1 : 0)
                            .animation(.spring(response: 0.4, dampingFraction: 0.6), value: showCheckmark)
                    }
                    
                    // Room assignment
                    Text("Assigned Room: 5")
                        .font(AppFonts.medium(size: 14))
                        .foregroundColor(AppColors.textSecondary)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 10)
                        .background(AppColors.inputBackground)
                        .cornerRadius(25)
                    
                    Spacer().frame(height: 10)
                }
                .padding(24)
                .background(Color.white)
                .cornerRadius(24)
                .shadow(color: Color.black.opacity(0.1), radius: 20, x: 0, y: 10)
                .frame(width: 300)
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                showCheckmark = true
            }
        }
    }
}

#Preview("Configuration") {
    ConfigurationView(onFinish: {}, onBack: {})
}

#Preview("Success") {
    SuccessView(onDone: {})
}
