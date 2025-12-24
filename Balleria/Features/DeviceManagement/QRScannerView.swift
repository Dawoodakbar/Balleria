import SwiftUI

struct QRScannerView: View {
    var onBack: () -> Void
    var onDetected: () -> Void
    
    var body: some View {
        ZStack {
            // Gradient background
            LinearGradient(
                gradient: Gradient(colors: [AppColors.primary, AppColors.primary.opacity(0.8)]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack {
                // Back button
                HStack {
                    Button(action: onBack) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Color.white.opacity(0.2))
                            .clipShape(Circle())
                    }
                    Spacer()
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)
                
                Spacer()
                
                // QR Scanner Frame
                QRScannerFrame()
                    .onTapGesture {
                        // Simulate QR detection
                        onDetected()
                    }
                
                Spacer()
                
                // Bottom text
                Text("Scan QR Code to Continue")
                    .font(AppFonts.medium(size: 16))
                    .foregroundColor(.white)
                    .padding(.bottom, 50)
            }
        }
    }
}

// MARK: - QR Scanner Frame
struct QRScannerFrame: View {
    @State private var isAnimating = false
    
    var body: some View {
        ZStack {
            // Outer frame with rounded corners
            RoundedRectangle(cornerRadius: 25)
                .stroke(Color.white.opacity(0.5), lineWidth: 2)
                .frame(width: 250, height: 250)
            
            // Corner brackets
            QRCorners()
            
            // QR Code placeholder (simulated)
            VStack(spacing: 8) {
                Image(systemName: "qrcode")
                    .font(.system(size: 100))
                    .foregroundColor(.white.opacity(0.3))
            }
            
            // Scanning line animation
            Rectangle()
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [Color.white.opacity(0), Color.white.opacity(0.8), Color.white.opacity(0)]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .frame(width: 220, height: 3)
                .offset(y: isAnimating ? 100 : -100)
                .animation(
                    Animation.easeInOut(duration: 2)
                        .repeatForever(autoreverses: true),
                    value: isAnimating
                )
        }
        .onAppear {
            isAnimating = true
        }
    }
}

// MARK: - QR Corners
struct QRCorners: View {
    var body: some View {
        ZStack {
            // Top left
            CornerShape()
                .stroke(Color.white, lineWidth: 4)
                .frame(width: 40, height: 40)
                .offset(x: -105, y: -105)
            
            // Top right
            CornerShape()
                .stroke(Color.white, lineWidth: 4)
                .frame(width: 40, height: 40)
                .rotationEffect(.degrees(90))
                .offset(x: 105, y: -105)
            
            // Bottom left
            CornerShape()
                .stroke(Color.white, lineWidth: 4)
                .frame(width: 40, height: 40)
                .rotationEffect(.degrees(-90))
                .offset(x: -105, y: 105)
            
            // Bottom right
            CornerShape()
                .stroke(Color.white, lineWidth: 4)
                .frame(width: 40, height: 40)
                .rotationEffect(.degrees(180))
                .offset(x: 105, y: 105)
        }
    }
}

// MARK: - Corner Shape
struct CornerShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        return path
    }
}

#Preview {
    QRScannerView(onBack: {}, onDetected: {})
}
