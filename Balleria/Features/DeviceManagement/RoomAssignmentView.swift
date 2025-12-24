import SwiftUI

struct RoomAssignmentView: View {
    @State private var floorNo: String = ""
    @State private var roomNo: String = ""
    var onContinue: () -> Void
    var onBack: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            HeaderView(title: "Assign Device to Room", onBack: onBack)
            
            ZStack {
                AppColors.backgroundSecondary.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    BalleriaCard {
                        VStack(spacing: 25) {
                            // Floor No
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Floor No")
                                    .font(AppFonts.semiBold(size: 14))
                                    .foregroundColor(AppColors.textPrimary)
                                
                                Menu {
                                    ForEach(1...10, id: \.self) { floor in
                                        Button("\(floor)") {
                                            floorNo = "\(floor)"
                                        }
                                    }
                                } label: {
                                    HStack {
                                        Text(floorNo.isEmpty ? "Select Floor" : floorNo)
                                            .font(AppFonts.regular(size: 14))
                                            .foregroundColor(floorNo.isEmpty ? .gray : .black)
                                        Spacer()
                                        Image(systemName: "chevron.down")
                                            .font(.system(size: 12))
                                            .foregroundColor(.gray)
                                    }
                                    .padding()
                                    .background(AppColors.inputBackground)
                                    .cornerRadius(12)
                                }
                            }
                            
                            // Room No
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Room No")
                                    .font(AppFonts.semiBold(size: 14))
                                    .foregroundColor(AppColors.textPrimary)
                                
                                Menu {
                                    ForEach(1...50, id: \.self) { room in
                                        Button("\(room)") {
                                            roomNo = "\(room)"
                                        }
                                    }
                                } label: {
                                    HStack {
                                        Text(roomNo.isEmpty ? "Select Room" : roomNo)
                                            .font(AppFonts.regular(size: 14))
                                            .foregroundColor(roomNo.isEmpty ? .gray : .black)
                                        Spacer()
                                        Image(systemName: "chevron.down")
                                            .font(.system(size: 12))
                                            .foregroundColor(.gray)
                                    }
                                    .padding()
                                    .background(AppColors.inputBackground)
                                    .cornerRadius(12)
                                }
                            }
                            
                            Spacer().frame(height: 50)
                            
                            BalleriaButton(title: "Continue", style: .primary) {
                                onContinue()
                            }
                        }
                        .padding(.vertical, 20)
                    }
                    .padding(.horizontal, 24)
                    .offset(y: -40)
                    
                    Spacer()
                }
            }
        }
        .background(AppColors.primary.ignoresSafeArea())
    }
}

#Preview {
    RoomAssignmentView(onContinue: {}, onBack: {})
}
