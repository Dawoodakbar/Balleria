import SwiftUI

struct RoomAssignmentView: View {
    @State private var floorNo: String = ""
    @State private var roomNo: String = ""
    var onContinue: () -> Void
    var onBack: () -> Void
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            AppColors.primary.ignoresSafeArea()
            
            VStack(spacing: 0) {
                VStack(alignment: .leading, spacing: 0) {
                    HStack {
                        Button(action: onBack) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(AppColors.primary)
                                .padding(10)
                                .background(Color.white)
                                .clipShape(Circle())
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                    .padding(.bottom, 16)
                    
                    Text("Assign Device to Room")
                        .font(AppFonts.bold(size: 24))
                        .foregroundColor(AppColors.primary)
                        .frame(maxWidth: .infinity)
                        .padding(.bottom, 24)
                }
                .background(Color.white)
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 30) {
                        // Floor No (Used as Room No in design screenshots)
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Room No")
                                .font(AppFonts.medium(size: 14))
                                .foregroundColor(AppColors.textPrimary)
                            
                            TextField("4", text: $floorNo)
                                .padding()
                                .background(AppColors.inputBackground)
                                .cornerRadius(25)
                                .font(AppFonts.regular(size: 14))
                        }
                        
                        // Room No
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Room No")
                                .font(AppFonts.medium(size: 14))
                                .foregroundColor(AppColors.textPrimary)
                            
                            TextField("2", text: $roomNo)
                                .padding()
                                .background(AppColors.inputBackground)
                                .cornerRadius(25)
                                .font(AppFonts.regular(size: 14))
                        }
                        
                        Spacer()
                            .frame(height: 20)
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 40)
                }
                .background(Color.white)
                
                VStack(spacing: 0) {
                    BalleriaButton(title: "Continue", style: .primary) {
                        onContinue()
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 20)
                    .padding(.bottom, 20)
                }
                .background(Color.white)
                .ignoresSafeArea(edges: .bottom)
            }
            .background(Color.white)
            .cornerRadius(40, corners: [.topLeft, .topRight])
        }
    }
}

#Preview {
    RoomAssignmentView(onContinue: {}, onBack: {})
}
