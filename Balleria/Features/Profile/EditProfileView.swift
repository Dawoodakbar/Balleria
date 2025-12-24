import SwiftUI

struct EditProfileView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var userName: String = MockData.currentUser.name
    @State private var showImagePicker = false
    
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
                
                Text("Edit Profile")
                    .font(AppFonts.bold(size: 20))
                    .foregroundColor(AppColors.primary)
                
                Spacer()
                
                Spacer().frame(width: 40)
            }
            .padding()
            
            ScrollView {
                VStack(spacing: 30) {
                    // Profile Image
                    ZStack(alignment: .bottomTrailing) {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .frame(width: 120, height: 120)
                            .foregroundColor(AppColors.primary.opacity(0.8))
                        
                        Button(action: { showImagePicker = true }) {
                            Image(systemName: "camera.fill")
                                .font(.system(size: 14))
                                .padding(10)
                                .background(AppColors.primary)
                                .foregroundColor(.white)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.white, lineWidth: 3))
                        }
                        .offset(x: 5, y: 5)
                    }
                    .padding(.top, 40)
                    
                    // Name Field
                    VStack(alignment: .leading, spacing: 10) {
                        Text("User Name")
                            .font(AppFonts.semiBold(size: 14))
                            .foregroundColor(AppColors.primary)
                        
                        HStack {
                            TextField("Enter Your Name", text: $userName)
                                .font(AppFonts.regular(size: 16))
                            
                            Image(systemName: "person")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.gray.opacity(0.1)))
                    }
                    .padding(.horizontal)
                    
                    Spacer().frame(height: 100)
                    
                    // Save Button
                    Button(action: { presentationMode.wrappedValue.dismiss() }) {
                        Text("Save")
                            .font(AppFonts.bold(size: 16))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 55)
                            .background(AppColors.primary)
                            .cornerRadius(27.5)
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                }
            }
        }
        .navigationBarHidden(true)
        .background(AppColors.backgroundSecondary.ignoresSafeArea())
    }
}

#Preview {
    EditProfileView()
}
