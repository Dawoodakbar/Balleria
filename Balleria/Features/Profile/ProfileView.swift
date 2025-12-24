import SwiftUI

struct ProfileView: View {
    @State private var showLogoutAlert = false
    @State private var showLanguageSheet = false
    @State private var notificationsEnabled = true
    @State private var darkModeEnabled = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // Profile Header
                ProfileHeaderSection()
                
                // Settings Section
                SettingsSection(
                    notificationsEnabled: $notificationsEnabled,
                    darkModeEnabled: $darkModeEnabled,
                    showLanguageSheet: $showLanguageSheet
                )
                
                // Support Section
                SupportSection(showLogoutAlert: $showLogoutAlert)
            }
        }
        .background(AppColors.backgroundSecondary.ignoresSafeArea())
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Are You Sure You want To Log OUT", isPresented: $showLogoutAlert) {
            Button("Yes", role: .destructive) {
                // Log out action
            }
            Button("Cancel", role: .cancel) {}
        }
        .sheet(isPresented: $showLanguageSheet) {
            LanguageSelectionSheet(isPresented: $showLanguageSheet)
                .presentationDetents([.medium])
        }
    }
}

// MARK: - Profile Header Section
struct ProfileHeaderSection: View {
    var body: some View {
        VStack(spacing: 15) {
            ZStack(alignment: .bottomTrailing) {
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .frame(width: 100, height: 100)
                    .foregroundColor(AppColors.primary.opacity(0.8))
                
                Button(action: {}) {
                    Image(systemName: "camera.fill")
                        .font(.system(size: 12))
                        .padding(8)
                        .background(AppColors.primary)
                        .foregroundColor(.white)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(Color.white, lineWidth: 2))
                }
                .offset(x: 5, y: 5)
            }
            
            VStack(spacing: 4) {
                Text(MockData.currentUser.name)
                    .font(AppFonts.bold(size: 20))
                    .foregroundColor(AppColors.primary)
                
                Text(MockData.currentUser.email)
                    .font(AppFonts.regular(size: 14))
                    .foregroundColor(AppColors.textSecondary)
            }
            
            NavigationLink(destination: EditProfileView()) {
                HStack(spacing: 6) {
                    Text("Edit Profile")
                    Image(systemName: "pencil")
                }
                .font(AppFonts.semiBold(size: 14))
                .foregroundColor(.white)
                .padding(.horizontal, 24)
                .padding(.vertical, 10)
                .background(AppColors.primary)
                .cornerRadius(25)
            }
        }
        .padding(.top, 20)
    }
}

// MARK: - Settings Section
struct SettingsSection: View {
    @Binding var notificationsEnabled: Bool
    @Binding var darkModeEnabled: Bool
    @Binding var showLanguageSheet: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Settings")
                .font(AppFonts.bold(size: 18))
                .foregroundColor(AppColors.primary)
                .padding(.horizontal)
            
            VStack(spacing: 0) {
                SettingsRow(icon: "bell.fill", title: "Notifications") {
                    Toggle("", isOn: $notificationsEnabled)
                        .labelsHidden()
                        .tint(AppColors.primary)
                }
                
                Divider().padding(.horizontal)
                
                Button(action: { showLanguageSheet = true }) {
                    SettingsRow(icon: "globe", title: "Language", value: "English", isNavigation: true)
                }
                .buttonStyle(PlainButtonStyle())
                
                Divider().padding(.horizontal)
                
                NavigationLink(destination: ChangePasswordView()) {
                    SettingsRow(icon: "lock.fill", title: "Change Password", isNavigation: true)
                }
                
                Divider().padding(.horizontal)
                
                SettingsRow(icon: "moon.fill", title: "Dark Mode") {
                    Toggle("", isOn: $darkModeEnabled)
                        .labelsHidden()
                        .tint(AppColors.primary)
                }
            }
            .background(Color.white)
            .cornerRadius(15)
            .padding(.horizontal)
        }
    }
}

// MARK: - Support Section
struct SupportSection: View {
    @Binding var showLogoutAlert: Bool
    
    var body: some View {
        VStack(spacing: 0) {
            NavigationLink(destination: ReportSuspiciousActivityView()) {
                SettingsRow(icon: "exclamationmark.triangle.fill", title: "Report Suspicious Activity", isNavigation: true)
            }
            
            Divider().padding(.horizontal)
            
            NavigationLink(destination: FAQView()) {
                SettingsRow(icon: "questionmark.circle.fill", title: "FAQ's", isNavigation: true)
            }
            
            Divider().padding(.horizontal)
            
            NavigationLink(destination: ContactUsView()) {
                SettingsRow(icon: "envelope.fill", title: "Contact Us", isNavigation: true)
            }
            
            Divider().padding(.horizontal)
            
            Button(action: { showLogoutAlert = true }) {
                SettingsRow(icon: "rectangle.portrait.and.arrow.right", title: "Log Out", iconColor: .red, titleColor: .red)
            }
        }
        .background(Color.white)
        .cornerRadius(15)
        .padding(.horizontal)
        .padding(.bottom, 20)
    }
}

// MARK: - Settings Row
struct SettingsRow<Content: View>: View {
    let icon: String
    let title: String
    var value: String? = nil
    var iconColor: Color = AppColors.primary
    var titleColor: Color = .black
    var isNavigation: Bool = false
    var content: () -> Content
    
    init(icon: String, title: String, value: String? = nil, iconColor: Color = AppColors.primary, titleColor: Color = .black, isNavigation: Bool = false, @ViewBuilder content: @escaping () -> Content = { EmptyView() }) {
        self.icon = icon
        self.title = title
        self.value = value
        self.iconColor = iconColor
        self.titleColor = titleColor
        self.isNavigation = isNavigation
        self.content = content
    }
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundColor(iconColor)
                .frame(width: 24)
            
            Text(title)
                .font(AppFonts.medium(size: 16))
                .foregroundColor(titleColor)
            
            Spacer()
            
            if let value = value {
                Text(value)
                    .font(AppFonts.regular(size: 14))
                    .foregroundColor(AppColors.textSecondary)
            }
            
            content()
            
            if isNavigation {
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(AppColors.textSecondary)
            }
        }
        .padding()
    }
}

// MARK: - Language Selection Sheet
struct LanguageSelectionSheet: View {
    @Binding var isPresented: Bool
    @State private var selectedLanguage = "English"
    
    let languages = ["English", "German", "French"]
    
    var body: some View {
        VStack(spacing: 0) {
            // Handle
            Capsule()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 5)
                .padding(.top, 12)
            
            Text("Choose Language")
                .font(AppFonts.bold(size: 18))
                .foregroundColor(AppColors.primary)
                .padding(.top, 20)
                .padding(.bottom, 25)
            
            VStack(spacing: 8) {
                ForEach(languages, id: \.self) { language in
                    LanguageOption(
                        title: language,
                        isSelected: selectedLanguage == language
                    ) {
                        selectedLanguage = language
                        isPresented = false
                    }
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 30)
            
            Spacer()
        }
    }
}

// MARK: - Language Option
struct LanguageOption: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .font(AppFonts.medium(size: 16))
                    .foregroundColor(isSelected ? .white : .black)
                Spacer()
                
                if isSelected {
                    Image(systemName: "checkmark")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                }
            }
            .padding()
            .background(isSelected ? AppColors.primary : Color.gray.opacity(0.1))
            .cornerRadius(12)
        }
    }
}

#Preview {
    NavigationView {
        ProfileView()
    }
}
