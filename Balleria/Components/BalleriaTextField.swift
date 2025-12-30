import SwiftUI

//struct BalleriaTextField: View {
//    let label: String
//    let placeholder: String
//    @Binding var text: String
//    var iconName: String? = nil
//    var isSecure: Bool = false
//    
//    var body: some View {
//        VStack(alignment: .leading, spacing: 14) {
//            Text(label)
//                .font(AppFonts.medium(size: 14))
//                .foregroundColor(AppColors.textPrimary)
//            
//            HStack {
//                if isSecure {
//                    SecureField(placeholder, text: $text)
//                        .font(AppFonts.regular(size: 12))
//                } else {
//                    TextField(placeholder, text: $text)
//                        .font(AppFonts.regular(size: 12))
//                }
//                
//                if let icon = iconName {
//                    Image(systemName: icon)
//                        .foregroundColor(AppColors.textPrimary)
//                }
//            }
//            
//            .padding()
//            .background(AppColors.inputBackground)
//            .clipShape(.capsule)
//            .frame(width: 343, height: 46)
//        } 
//        
//    }
//}

#Preview {
    VStack(spacing: 20) {
        BalleriaTextField(label: "Email", placeholder: "Enter Your Email Address", text: .constant(""), iconName: "envelope.fill")
        BalleriaTextField(label: "Password", placeholder: "Enter Your Password", text: .constant(""), iconName: "eye.slash.fill", isSecure: true)
    }
    .padding()
}
