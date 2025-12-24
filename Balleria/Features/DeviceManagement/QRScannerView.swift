import SwiftUI

struct QRScannerView: View {
    var onBack: () -> Void
    var onDetected: () -> Void
    
    var body: some View {
        ZStack {
            AppColors.primary.ignoresSafeArea()
            
            VStack {
                HStack {
                    Button(action: onBack) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Color.white.opacity(0.1))
                            .clipShape(Circle())
                    }
                    Spacer()
                }
                .padding()
                
                Spacer()
                
                // Scanner Frame
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.white.opacity(0.5), lineWidth: 2)
                        .frame(width: 250, height: 250)
                    
                    // QR Corners (Simulated)
                    ScannerBracket()
                        .stroke(Color.white, lineWidth: 4)
                        .frame(width: 280, height: 280)
                    
                    // QR Image Mock
                    Image(systemName: "qrcode")
                        .resizable()
                        .frame(width: 150, height: 150)
                        .foregroundColor(.white)
                }
                
                Spacer()
                
                HStack(spacing: 12) {
                    Image(systemName: "qrcode.viewfinder")
                    Text("Scan QR Code to Continue")
                        .font(AppFonts.medium(size: 14))
                }
                .foregroundColor(.white)
                .padding(.bottom, 40)
                
                // Secret button to simulate detection for the prototype
                Button("Simulate Detection") {
                    onDetected()
                }
                .foregroundColor(.white.opacity(0.3))
                .font(.caption)
                .padding(.bottom, 20)
            }
        }
    }
}

struct ScannerBracket: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let length: CGFloat = 40
        
        // Top Left
        path.move(to: CGPoint(x: rect.minX, y: rect.minY + length))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.minX + length, y: rect.minY))
        
        // Top Right
        path.move(to: CGPoint(x: rect.maxX - length, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY + length))
        
        // Bottom Right
        path.move(to: CGPoint(x: rect.maxX, y: rect.maxY - length))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.maxX - length, y: rect.maxY))
        
        // Bottom Left
        path.move(to: CGPoint(x: rect.minX + length, y: rect.maxY ))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY - length))
        
        return path
    }
}

#Preview {
    QRScannerView(onBack: {}, onDetected: {})
}
