import SwiftUI

enum UserRole: String, CaseIterable, Identifiable {
    case admin = "Admin"
    case housekeeping = "HouseKeeping"
    case technician = "Technician"
    
    var id: String { self.rawValue }
    
    var icon: String {
        switch self {
        case .admin: return "person.badge.key.fill"
        case .housekeeping: return "broom.fill"
        case .technician: return "hammer.fill"
        }
    }
}

struct RoleSelectionView: View {
    @ObservedObject var locManager = LocalizationManager.shared
    @State private var selectedRole: UserRole? = nil
    var onContinue: (UserRole) -> Void
    var onBack: () -> Void
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        VStack(spacing: 30) {
            HStack {
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(AppColors.textPrimary)
                        .padding(12)
                        .background(Color.white)
                        .clipShape(Circle())
                        .shadow(radius: 2)
                }
                Spacer()
                LanguageSwitcher()
            }
            .padding(.horizontal)
            
            Text("choose_role".localized(locManager.currentLanguage))
                .font(AppFonts.bold(size: 24))
                .foregroundColor(AppColors.textPrimary)
                .padding(.top, 20)
            
            LazyVGrid(columns: columns, spacing: 20) {
                ForEach(UserRole.allCases) { role in
                    RoleCard(role: role, isSelected: selectedRole == role) {
                        selectedRole = role
                    }
                }
            }
            .padding(.horizontal, 24)
            
            Spacer()
            
            BalleriaButton(title: "continue".localized(locManager.currentLanguage), style: .primary) {
                if let role = selectedRole {
                    onContinue(role)
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 30)
            .opacity(selectedRole == nil ? 0.5 : 1.0)
            .disabled(selectedRole == nil)
        }
        .background(AppColors.backgroundSecondary.ignoresSafeArea())
    }
}

struct RoleCard: View {
    let role: UserRole
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 20) {
                ZStack(alignment: .topTrailing) {
                    VStack {
                        Image(systemName: role.icon)
                            .font(.system(size: 40))
                            .foregroundColor(AppColors.primary)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 120)
                    
                    if isSelected {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(AppColors.primary)
                            .padding(8)
                    }
                }
                
                Text(role.rawValue)
                    .font(AppFonts.semiBold(size: 14))
                    .foregroundColor(AppColors.textLight)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(AppColors.primary)
            }
            .background(Color.white)
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(AppColors.primary, lineWidth: isSelected ? 2 : 0)
            )
            .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 5)
        }
    }
}

#Preview {
    RoleSelectionView(onContinue: { _ in }, onBack: {})
}
