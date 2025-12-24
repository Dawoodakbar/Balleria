import SwiftUI

struct ChangePasswordView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var oldPassword = ""
    @State private var newPassword = ""
    @State private var confirmPassword = ""
    @State private var showOldPassword = false
    @State private var showNewPassword = false
    @State private var showConfirmPassword = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Button(action: { presentationMode.wrappedValue.dismiss() }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(AppColors.primary)
                }
                
                Spacer()
                
                Text("Change Password")
                    .font(AppFonts.bold(size: 20))
                    .foregroundColor(AppColors.primary)
                
                Spacer()
                
                Spacer().frame(width: 40)
            }
            .padding()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 25) {
                    // Old Password
                    PasswordField(
                        label: "Old Password",
                        placeholder: "Enter Your old Password",
                        text: $oldPassword,
                        isVisible: $showOldPassword
                    )
                    
                    // New Password
                    PasswordField(
                        label: "New Password",
                        placeholder: "Enter Your New Password",
                        text: $newPassword,
                        isVisible: $showNewPassword
                    )
                    
                    // Confirm Password
                    PasswordField(
                        label: "Confirm Password",
                        placeholder: "Enter Your Password",
                        text: $confirmPassword,
                        isVisible: $showConfirmPassword
                    )
                    
                    Spacer().frame(height: 80)
                    
                    // Update Button
                    Button(action: { presentationMode.wrappedValue.dismiss() }) {
                        Text("Update")
                            .font(AppFonts.bold(size: 16))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 55)
                            .background(AppColors.primary)
                            .cornerRadius(27.5)
                    }
                    .padding(.bottom, 20)
                }
                .padding()
            }
        }
        .navigationBarHidden(true)
        .background(AppColors.backgroundSecondary.ignoresSafeArea())
    }
}

// MARK: - Password Field
struct PasswordField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    @Binding var isVisible: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(AppFonts.semiBold(size: 14))
                .foregroundColor(AppColors.primary)
            
            HStack {
                if isVisible {
                    TextField(placeholder, text: $text)
                        .font(AppFonts.regular(size: 14))
                } else {
                    SecureField(placeholder, text: $text)
                        .font(AppFonts.regular(size: 14))
                }
                
                Button(action: { isVisible.toggle() }) {
                    Image(systemName: isVisible ? "eye.fill" : "eye.slash.fill")
                        .foregroundColor(AppColors.textSecondary)
                }
            }
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.gray.opacity(0.1)))
        }
    }
}

#Preview {
    ChangePasswordView()
}
