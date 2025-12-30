import SwiftUI

struct HeaderView: View {
    let title: String
    let onBack: () -> Void
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            AppColors.primary.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 10) {
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(AppColors.primary)
                        .padding(10)
                        .background(Color.white)
                        .clipShape(Circle())
                }
                .padding(.top, 20)
                
                Text(title)
                    .font(AppFonts.bold(size: 24))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .multilineTextAlignment(.center)
                    .offset(y: 40)
            }
            .padding(.horizontal, 24)
            
            // White rounded top
            VStack {
                Spacer()
                AppColors.backgroundSecondary
                    .frame(height: 100)
                    .cornerRadius(40, corners: [.topLeft, .topRight])
            }
        }
        .frame(height: 200)
    }
}

// MARK: - Info Row
struct InfoRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .font(AppFonts.medium(size: 14))
                .foregroundColor(AppColors.textSecondary)
            Spacer()
            Text(value)
                .font(AppFonts.semiBold(size: 14))
                .foregroundColor(AppColors.textPrimary)
        }
    }
}
// MARK: - Empty Section View
struct EmptySectionView: View {
    let icon: String
    let message: String
    
    var body: some View {
        VStack(spacing: 15) {
            Image(systemName: icon)
                .font(.system(size: 40))
                .foregroundColor(AppColors.textSecondary.opacity(0.5))
            
            Text(message)
                .font(AppFonts.medium(size: 14))
                .foregroundColor(AppColors.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }
}

// MARK: - Page Header
struct PageHeader: View {
    let title: String
    var showBackButton: Bool = true
    var onBack: (() -> Void)? = nil
    var trailing: AnyView? = nil
    
    var body: some View {
        HStack {
            if showBackButton {
                Button(action: { onBack?() }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(AppColors.primary)
                }
            } else {
                Spacer().frame(width: 40)
            }
            
            Spacer()
            
            Text(title)
                .font(AppFonts.bold(size: 20))
                .foregroundColor(AppColors.primary)
            
            Spacer()
            
            if let trailing = trailing {
                trailing
            } else {
                Spacer().frame(width: 40)
            }
        }
        .padding()
    }
}

// MARK: - Status Badge
struct StatusBadge: View {
    let status: DeviceStatus
    
    var body: some View {
        HStack(spacing: 4) {
            Circle()
                .fill(statusColor)
                .frame(width: 8, height: 8)
            
            Text(status.rawValue)
                .font(AppFonts.semiBold(size: 12))
                .foregroundColor(statusColor)
        }
    }
    
    var statusColor: Color {
        switch status {
        case .healthy: return AppColors.success
        case .serviceDue: return AppColors.warning
        case .offline: return AppColors.error
        }
    }
}

// MARK: - Helper function for time ago
func timeAgo(_ date: Date) -> String {
    let formatter = RelativeDateTimeFormatter()
    formatter.unitsStyle = .full
    return formatter.localizedString(for: date, relativeTo: Date())
}


// MARK: - Checkbox Toggle Style
struct CheckboxToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        Button(action: {
            configuration.isOn.toggle()
        }) {
            HStack {
                Image(systemName: configuration.isOn ? "checkmark.square.fill" : "square")
                    .foregroundColor(configuration.isOn ? AppColors.primary : .gray)
                    .font(.system(size: 20))
                
                configuration.label
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
}
