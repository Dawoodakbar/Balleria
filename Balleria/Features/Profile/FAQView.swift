import SwiftUI

struct FAQView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var expandedItemId: UUID? = nil
    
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
                
                Text("FAQ's")
                    .font(AppFonts.bold(size: 20))
                    .foregroundColor(AppColors.primary)
                
                Spacer()
                
                Spacer().frame(width: 40)
            }
            .padding()
            
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(MockData.faqs) { item in
                        FAQRow(item: item, isExpanded: expandedItemId == item.id) {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                if expandedItemId == item.id {
                                    expandedItemId = nil
                                } else {
                                    expandedItemId = item.id
                                }
                            }
                        }
                    }
                }
                .padding()
            }
        }
        .navigationBarHidden(true)
        .background(AppColors.backgroundSecondary.ignoresSafeArea())
    }
}

// MARK: - FAQ Row
struct FAQRow: View {
    let item: FAQItem
    let isExpanded: Bool
    let action: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Button(action: action) {
                HStack {
                    Text(item.question)
                        .font(AppFonts.medium(size: 14))
                        .foregroundColor(AppColors.primary)
                        .multilineTextAlignment(.leading)
                    
                    Spacer()
                    
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.right")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(AppColors.primary)
                }
                .padding()
            }
            
            if isExpanded {
                VStack(alignment: .leading, spacing: 10) {
                    Divider()
                    
                    Text("A: \(item.answer)")
                        .font(AppFonts.regular(size: 13))
                        .foregroundColor(AppColors.textSecondary)
                        .padding(.horizontal)
                        .padding(.bottom)
                }
            }
        }
        .background(Color.white)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.gray.opacity(0.1), lineWidth: 1)
        )
    }
}

#Preview {
    FAQView()
}
