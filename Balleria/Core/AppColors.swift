import SwiftUI

struct AppColors {
    // Primary Navy/Dark Blue
    static let primary = Color("BalleriaDarkBlue")
    
    
    // Teal/Cyan Smoke effect
    static let accent = Color("BalleriaTeal")
    
    // Secondary/Light Blue
    static let secondary = Color("BalleriaLightBlue")
    
    // Gradient Colors
    static let gradientStart = Color("BalleriaGradientStart")
    static let gradientEnd = Color("BalleriaGradientEnd")
    
    // Backgrounds
    static let backgroundPrimary = Color("BalleriaDarkBlue") // Defaulting to dark as per some screens, or handle per view
    static let backgroundSecondary = Color(hex: "F5F7FA") // Keep or replace if there's a specific asset
    
    // Forms & Inputs
    static let inputBackground = Color(hex: "F2F2F2")
    static let inputBorder = Color(hex: "E0E0E0")
    
    // Text
    static let textPrimary = Color("BalleriaDarkBlue")
    static let deep = Color("BalleriaDeepBlue")
    static let textSecondary = Color(hex: "717171")
    static let textLight = Color(hex: "FFFFFF")
    
    // Status
    static let success = Color(hex: "4CAF50")
    static let warning = Color(hex: "FF9800")
    static let error = Color(hex: "F44336")
    
    // Map & Location
    static let mapIndicator = Color(hex: "E74C3C")
    static let mapIndicatorShadow = Color(hex: "E74C3C").opacity(0.3)
    
    // Cards & Sections
    static let cardBackground = Color(hex: "FFFFFF")
    static let divider = Color(hex: "E0E0E0")
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
