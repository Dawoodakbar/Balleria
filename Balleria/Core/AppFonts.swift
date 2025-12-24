import SwiftUI

struct AppFonts {
    static func bold(size: CGFloat) -> Font {
        return .system(size: size, weight: .bold, design: .rounded)
    }
    
    static func semiBold(size: CGFloat) -> Font {
        return .system(size: size, weight: .semibold, design: .rounded)
    }
    
    static func medium(size: CGFloat) -> Font {
        return .system(size: size, weight: .medium, design: .rounded)
    }
    
    static func regular(size: CGFloat) -> Font {
        return .system(size: size, weight: .regular, design: .rounded)
    }
}
