import SwiftUI

struct ConfigurationView: View {
    var onFinish: () -> Void
    var onBack: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            HeaderView(title: "Initial Configuration", onBack: onBack)
            
            ZStack {
                AppColors.backgroundSecondary.ignoresSafeArea()
                
                VStack(spacing: 40) {
                    Spacer()
                    
                    // Loading Animation Mock
                    ZStack {
                        Circle()
                            .stroke(AppColors.primary.opacity(0.1), lineWidth: 8)
                            .frame(width: 100, height: 100)
                        
                        ForEach(0..<8) { i in
                            Circle()
                                .fill(AppColors.primary)
                                .frame(width: 12, height: 12)
                                .offset(y: -44)
                                .rotationEffect(.degrees(Double(i) * 45))
                                .opacity(1.0 - Double(i) * 0.1)
                        }
                    }
                    
                    Text("Connecting To Device")
                        .font(AppFonts.semiBold(size: 18))
                        .foregroundColor(AppColors.primary)
                    
                    Spacer()
                    
                    // Auto-advance simulation button
                    Button("Simulate Done") {
                        onFinish()
                    }
                    .foregroundColor(AppColors.primary.opacity(0.3))
                }
                .padding(.bottom, 100)
            }
        }
        .background(AppColors.primary.ignoresSafeArea())
    }
}

struct SuccessView: View {
    var onDone: () -> Void
    
    var body: some View {
        ZStack {
            // Blurred background (simulated with dark overlay)
            AppColors.primary.opacity(0.8).ignoresSafeArea()
            
            VStack {
                BalleriaCard {
                    VStack(spacing: 24) {
                        HStack {
                            Spacer()
                            Button(action: onDone) {
                                Image(systemName: "xmark")
                                    .foregroundColor(AppColors.textSecondary)
                            }
                        }
                        
                        Text("Device Successfully Added")
                            .font(AppFonts.bold(size: 18))
                            .foregroundColor(AppColors.textPrimary)
                            .multilineTextAlignment(.center)
                        
                        Image(systemName: "checkmark.circle.fill")
                            .resizable()
                            .frame(width: 60, height: 60)
                            .foregroundColor(AppColors.success)
                        
                        Text("Assigned Room: 5")
                            .font(AppFonts.medium(size: 14))
                            .foregroundColor(AppColors.textSecondary)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 8)
                            .background(AppColors.inputBackground)
                            .cornerRadius(20)
                        
                        Spacer().frame(height: 20)
                    }
                }
                .frame(width: 300)
            }
        }
    }
}

#Preview {
    SuccessView(onDone: {})
}
