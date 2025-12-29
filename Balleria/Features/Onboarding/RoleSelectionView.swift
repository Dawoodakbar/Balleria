import SwiftUI

enum UserRole: String, CaseIterable, Identifiable {
    case admin = "Admin"
    case housekeeping = "HouseKeeping"
    case technician = "Technician"
    
    var id: String { self.rawValue }
    
    var icon: String {
        switch self {
        case .admin: return "adminIcon"
        case .housekeeping: return "houseKeepingIcon"
        case .technician: return "technicainIcon"
        }
    }
}

struct RoleSelectionView: View {
    @ObservedObject var locManager = LocalizationManager.shared
    @State private var selectedRole: UserRole? = nil
    var onContinue: (UserRole) -> Void
    var onBack: () -> Void
    
    var roles: [UserRole] { UserRole.allCases }
    
    var body: some View {
        ZStack {
            // Background - Light gray/white
            Color(hex: "F5F7FA")
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header with back button and language switcher
                HStack {
                    CustomBackButton(action: onBack)
                    Spacer()
                    LanguageSwitcher()
                        .zIndex(1000) // Ensure it floats above other content
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)
                
                // Title
                Text("choose_role".localized(locManager.currentLanguage))
                    .font(AppFonts.bold(size: 24))
                    .foregroundColor(AppColors.primary)
                    .padding(.top, 40)
                    .padding(.bottom, 40)
                
                // Roles Grid
                GeometryReader { geometry in
                    let cardWidth = (geometry.size.width - 16) / 2
                    
                    VStack(spacing: 16) {
                        // Row 1: Admin and HouseKeeping
                        if roles.count >= 2 {
                            HStack(spacing: 16) {
                                RoleCard(
                                    role: roles[0],
                                    isSelected: selectedRole == roles[0]
                                ) {
                                    selectedRole = roles[0]
                                }
                                .frame(width: cardWidth)
                                
                                RoleCard(
                                    role: roles[1],
                                    isSelected: selectedRole == roles[1]
                                ) {
                                    selectedRole = roles[1]
                                }
                                .frame(width: cardWidth)
                            }
                        }
                        
                        // Row 2: Technician (centered)
                        if roles.count >= 3 {
                            HStack {
                                Spacer()
                                RoleCard(
                                    role: roles[2],
                                    isSelected: selectedRole == roles[2]
                                ) {
                                    selectedRole = roles[2]
                                }
                                .frame(width: cardWidth)
                                Spacer()
                            }
                        }
                    }
                }
                .padding(.horizontal, 24)
                .frame(height: 390) // Fixed height for the cards area
                
                Spacer()
                
                // Continue Button
                Button(action: {
                    if let role = selectedRole {
                        onContinue(role)
                    }
                }) {
                    Text("continue".localized(locManager.currentLanguage))
                        .font(AppFonts.semiBold(size: 16))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(
                            RoundedRectangle(cornerRadius: 27)
                                .fill(AppColors.primary)
                        )
                        .shadow(color: AppColors.primary.opacity(0.25), radius: 8, x: 0, y: 4)
                        .opacity(selectedRole == nil ? 0.5 : 1.0)
                }
                .disabled(selectedRole == nil)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
    }
}

struct RoleCard: View {
    let role: UserRole
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 0) {
                // ICON AREA with proper centering
                ZStack {
                    // Background
                    RoundedRectangle(cornerRadius: 0)
                        .fill(AppColors.secondary.opacity(0.3))
                    
                    // Centered Icon (default center alignment)
                    Image(role.icon)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 64, height: 64)
                        .foregroundColor(AppColors.primary)
                }
                .frame(height: 140)
                
                
                // LABEL AREA
                Text(role.rawValue)
                    .font(AppFonts.semiBold(size: 16))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, minHeight: 48)
                    .background(AppColors.primary)
            }
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(alignment: .topTrailing) {
                if isSelected {
                    Image("checkMarkIcon")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 22, height: 22)
                        .padding(8)
                        
                }
            }
            .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: 4)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    RoleSelectionView(onContinue: { _ in }, onBack: {})
}
