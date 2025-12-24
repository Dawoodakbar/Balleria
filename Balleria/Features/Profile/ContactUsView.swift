import SwiftUI

struct ContactUsView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var email: String = MockData.currentUser.email
    @State private var message: String = ""
    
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
                
                Text("Contact Us")
                    .font(AppFonts.bold(size: 20))
                    .foregroundColor(AppColors.primary)
                
                Spacer()
                
                Spacer().frame(width: 40)
            }
            .padding()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 25) {
                    // Email Field
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Email")
                            .font(AppFonts.semiBold(size: 14))
                            .foregroundColor(AppColors.primary)
                        
                        HStack {
                            TextField("Enter email", text: $email)
                                .font(AppFonts.regular(size: 16))
                                .keyboardType(.emailAddress)
                                .autocapitalization(.none)
                            
                            Image(systemName: "envelope")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.gray.opacity(0.1)))
                    }
                    
                    // Message Field
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Add Your Message")
                            .font(AppFonts.semiBold(size: 14))
                            .foregroundColor(AppColors.primary)
                        
                        ZStack(alignment: .topLeading) {
                            TextEditor(text: $message)
                                .font(AppFonts.regular(size: 14))
                                .frame(height: 180)
                                .padding(8)
                                .background(Color.white)
                                .cornerRadius(12)
                                .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.gray.opacity(0.1)))
                            
                            if message.isEmpty {
                                Text("Type your message here...")
                                    .font(AppFonts.regular(size: 14))
                                    .foregroundColor(Color.gray.opacity(0.5))
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 16)
                                    .allowsHitTesting(false)
                            }
                        }
                    }
                    
                    Spacer().frame(height: 50)
                    
                    // Message Button
                    Button(action: { presentationMode.wrappedValue.dismiss() }) {
                        Text("Message")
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

#Preview {
    ContactUsView()
}
