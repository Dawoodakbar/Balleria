import SwiftUI

struct ConfigurationView: View {
    var onFinish: () -> Void
    var onBack: () -> Void
    @State private var isAnimating = false
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            AppColors.primary.ignoresSafeArea()
            
            VStack(spacing: 0) {
                VStack(alignment: .leading, spacing: 0) {
                    HStack {
                        Button(action: onBack) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(AppColors.primary)
                                .padding(10)
                                .background(Color.white)
                                .clipShape(Circle())
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                    .padding(.bottom, 16)
                    
                    Text("Initial Configuration")
                        .font(AppFonts.bold(size: 24))
                        .foregroundColor(AppColors.primary)
                        .frame(maxWidth: .infinity)
                        .padding(.bottom, 24)
                }
                .background(Color.white)
                
                VStack(spacing: 0) {
                    Spacer()
                    
                    // Loading Animation
                    ZStack {
                        ForEach(0..<8, id: \.self) { index in
                            Circle()
                                .fill(AppColors.primary)
                                .frame(width: 20, height: 20)
                                .scaleEffect(dotScale(for: index))
                                .offset(y: -50)
                                .rotationEffect(.degrees(Double(index) * 45))
                                .opacity(dotOpacity(for: index))
                        }
                    }
                    .rotationEffect(.degrees(isAnimating ? 360 : 0))
                    .animation(
                        Animation.linear(duration: 2.0)
                            .repeatForever(autoreverses: false),
                        value: isAnimating
                    )
                    
                    Text("Connecting To Device")
                        .font(AppFonts.medium(size: 18))
                        .foregroundColor(AppColors.primary)
                        .padding(.top, 80)
                    
                    Spacer()
                }
                .background(Color.white)
            }
            .background(Color.white)
            .cornerRadius(40, corners: [.topLeft, .topRight])
        }
        .onAppear {
            isAnimating = true
            // Auto-complete after 3 seconds for demo
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                onFinish()
            }
        }
    }
    
    private func dotScale(for index: Int) -> CGFloat {
        guard isAnimating else { return 0.3 }
        
        let rotationProgress = (Date().timeIntervalSince1970.truncatingRemainder(dividingBy: 2.0)) / 2.0
        let dotPosition = Double(index) / 8.0
        
        var phase = rotationProgress - dotPosition
        if phase < 0 { phase += 1.0 }
        
        // Pulse from small to large and back
        let scale: CGFloat
        if phase < 0.5 {
            // Growing phase: 0.3 to 1.5
            scale = 0.3 + (CGFloat(phase) * 2.4)
        } else {
            // Shrinking phase: 1.5 back to 0.3
            scale = 1.5 - (CGFloat(phase - 0.5) * 2.4)
        }
        
        return scale
    }
    
    private func dotOpacity(for index: Int) -> Double {
        guard isAnimating else { return 0 }
        
        let rotationProgress = (Date().timeIntervalSince1970.truncatingRemainder(dividingBy: 2.0)) / 2.0
        let dotPosition = Double(index) / 8.0
        
        var phase = rotationProgress - dotPosition
        if phase < 0 { phase += 1.0 }
        
        // Fade based on scale
        if phase < 0.5 {
            // Fading in as growing
            return 0.3 + (phase * 1.4)
        } else {
            // Fading out as shrinking
            return 1.7 - ((phase - 0.5) * 1.4)
        }
    }
}

// MARK: - Success View
struct SuccessView: View {
    var onDone: () -> Void
    @State private var showCheckmark = false
    
    var body: some View {
        ZStack {
            // Blurred background
            Color.black.opacity(0.4)
                .ignoresSafeArea()
            
            VStack {
                VStack(spacing: 6) {
                    Text("Device Successfully Added")
                        .font(AppFonts.semiBold(size: 14))
                        .foregroundColor(AppColors.deep)
                        .multilineTextAlignment(.center)
                    
                    // Success checkmark with concentric circles
                    ZStack {
                        // Outer circles
                        Circle()
                            .stroke(AppColors.primary.opacity(0.05), lineWidth: 1)
                            .frame(width: 140, height: 140)
                        
                        Circle()
                            .stroke(AppColors.primary.opacity(0.1), lineWidth: 1)
                            .frame(width: 115, height: 115)
                        
                        Circle()
                            .stroke(AppColors.primary.opacity(0.15), lineWidth: 1)
                            .frame(width: 90, height: 90)
                        
                        // Inner Navy Circle
                        Circle()
                            .fill(AppColors.primary)
                            .frame(width: 70, height: 70)
                        
                        Image(systemName: "checkmark")
                            .font(.system(size: 30, weight: .bold))
                            .foregroundColor(.white)
                            .scaleEffect(showCheckmark ? 1 : 0)
                            .animation(.spring(response: 0.4, dampingFraction: 0.6), value: showCheckmark)
                    }
                    
                    // Room assignment
                    HStack {
                        Text("Assigned Room: 5")
                            .font(AppFonts.medium(size: 14))
                            .foregroundColor(AppColors.textPrimary)
                    }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 10)
                    .background(AppColors.inputBackground.opacity(0.5))
                    .cornerRadius(25)
                }
                .padding(.vertical, 40)
                .padding(.horizontal, 24)
                .background(Color.white)
                .cornerRadius(24)
                .shadow(color: Color.black.opacity(0.1), radius: 20, x: 0, y: 10)
                .frame(width: 320)
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                showCheckmark = true
            }
        }
        .onTapGesture {
            onDone()
        }
    }
}

#Preview("Configuration") {
    ConfigurationView(onFinish: {}, onBack: {})
}

#Preview("Success") {
    SuccessView(onDone: {})
}
