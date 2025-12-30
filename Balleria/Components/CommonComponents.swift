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

// MARK: - Balleria Dropdown
struct BalleriaDropdown<T: Hashable>: View {
    let label: String
    let placeholder: String
    let options: [T]
    @Binding var selection: T?
    var displayString: (T) -> String = { "\($0)" }
    
    @State private var isExpanded: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(AppFonts.bold(size: 14))
                .foregroundColor(AppColors.primary)
            
            VStack(spacing: 0) {
                // Dropdown Button
                Button(action: { 
                    withAnimation(.easeInOut(duration: 0.2)) {
                        isExpanded.toggle() 
                    }
                }) {
                    HStack {
                        Text(selection != nil ? displayString(selection!) : placeholder)
                            .font(AppFonts.regular(size: 14))
                            .foregroundColor(selection != nil ? AppColors.textPrimary : .gray)
                        Spacer()
                        Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                            .font(.system(size: 12))
                            .foregroundColor(.gray)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(isExpanded ? 15 : 15)
                    .overlay(
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    )
                }
                
                // Dropdown Options
                if isExpanded {
                    VStack(alignment: .leading, spacing: 0) {
                        ForEach(Array(options.enumerated()), id: \.offset) { index, option in
                            Button(action: {
                                selection = option
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    isExpanded = false
                                }
                            }) {
                                HStack {
                                    Text(displayString(option))
                                        .font(AppFonts.regular(size: 14))
                                        .foregroundColor(AppColors.textPrimary)
                                    Spacer()
                                    if selection == option {
                                        Image(systemName: "checkmark")
                                            .font(.system(size: 14, weight: .bold))
                                            .foregroundColor(AppColors.primary)
                                    }
                                }
                                .padding()
                                .background(selection == option ? Color.gray.opacity(0.1) : Color.white)
                            }
                            
                            if index < options.count - 1 {
                                Divider()
                            }
                        }
                    }
                    .background(Color.white)
                    .cornerRadius(10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    )
                    .padding(.top, 4)
                }
            }
        }
    }
}

// MARK: - Balleria TextArea
struct BalleriaTextArea: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    var height: CGFloat = 100
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(AppFonts.bold(size: 14))
                .foregroundColor(AppColors.primary)
            
            ZStack(alignment: .topLeading) {
                TextEditor(text: $text)
                    .font(AppFonts.regular(size: 14))
                    .frame(height: height)
                    .padding(8)
                    .scrollContentBackground(.hidden)
                    .background(Color.white)
                    .cornerRadius(15)
                    .overlay(
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    )
                
                if text.isEmpty {
                    Text(placeholder)
                        .font(AppFonts.regular(size: 14))
                        .foregroundColor(Color.gray.opacity(0.5))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 16)
                        .allowsHitTesting(false)
                }
            }
        }
    }
}

// MARK: - Balleria Simple TextField (for forms without icons)
struct BalleriaSimpleTextField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(AppFonts.bold(size: 14))
                .foregroundColor(AppColors.primary)
            
            TextField(placeholder, text: $text)
                .font(AppFonts.regular(size: 14))
                .padding()
                .background(Color.white)
                .cornerRadius(15)
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                )
        }
    }
}

