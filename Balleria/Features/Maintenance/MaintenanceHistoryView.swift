import SwiftUI

struct MaintenanceHistoryView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 15) {
                ForEach(MockData.maintenanceHistory) { record in
                    MaintenanceHistoryCard(record: record)
                }
            }
            .padding()
        }
    }
}

// MARK: - Maintenance History Card
struct MaintenanceHistoryCard: View {
    let record: MaintenanceRecord
    
    var body: some View {
        HStack(spacing: 15) {
            // Icon
            VStack {
                Image(systemName: record.deviceType == .airSeat ? "toilet" : "air.purifier")
                    .font(.title2)
                    .foregroundColor(AppColors.primary)
            }
            .frame(width: 50, height: 50)
            .background(Color(white: 0.95))
            .cornerRadius(10)
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("Room\(record.room) - Floor \(record.floor)")
                        .font(AppFonts.bold(size: 14))
                        .foregroundColor(AppColors.textPrimary)
                    Spacer()
                }
                
                Text(record.deviceName)
                    .font(AppFonts.regular(size: 12))
                    .foregroundColor(AppColors.textSecondary)
                
                HStack(spacing: 4) {
                    Text("Task Performed:")
                        .font(AppFonts.semiBold(size: 12))
                        .foregroundColor(AppColors.error)
                    
                    HStack(spacing: 2) {
                        Text(record.taskPerformed)
                            .font(AppFonts.regular(size: 12))
                            .foregroundColor(AppColors.primary)
                        
                        Image(systemName: "checkmark")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(AppColors.success)
                    }
                }
                
                Text("Date & Time: \(formatDate(record.date))")
                    .font(AppFonts.regular(size: 11))
                    .foregroundColor(AppColors.textSecondary)
                
                Text("Performed By: \(record.performedBy)")
                    .font(AppFonts.regular(size: 11))
                    .foregroundColor(AppColors.textSecondary)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.gray.opacity(0.1), lineWidth: 1)
        )
    }
    
    func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM dd, yyyy | h:mm a"
        return formatter.string(from: date)
    }
}

#Preview {
    MaintenanceHistoryView()
}
