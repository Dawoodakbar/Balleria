import SwiftUI

struct RoomAssignmentView: View {
    @State private var roomNo = "4"
    @State private var floorNo = "2"
    var onContinue: () -> Void
    var onBack: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            HeaderView(title: "Assign Device to Room", onBack: onBack)
            
            ZStack {
                AppColors.backgroundSecondary.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    BalleriaCard {
                        VStack(spacing: 24) {
                            BalleriaTextField(label: "Room No", placeholder: "Enter Room No", text: $roomNo)
                            
                            BalleriaTextField(label: "Floor No", placeholder: "Enter Floor No", text: $floorNo)
                            
                            BalleriaButton(title: "Continue", style: .primary, action: onContinue)
                                .padding(.top, 100)
                        }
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
