import SwiftUI

struct DeviceDetectedView: View {
    @State private var selectedLoggingOption: LoggingOption = .cartridge
    @State private var showConfirmationSheet = false
    var onContinue: () -> Void
    var onBack: () -> Void
    
    enum LoggingOption: String, CaseIterable {
        case cartridge = "Confirm Cartridge Replacement"
        case cleaning = "Confirm Cleaning"
        case battery = "Confirm Battery Replacement"
    }
    
    var body: some View {
        VStack(spacing: 0) {
            HeaderView(title: "Device Detected", onBack: onBack)
            
            ZStack {
                AppColors.backgroundSecondary.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    BalleriaCard {
                        VStack(spacing: 25) {
                            // Device Info Card
                            VStack(alignment: .leading, spacing: 12) {
                                InfoRow(label: "Device ID:", value: "123456")
                                InfoRow(label: "Device Type:", value: "AirSeat")
                                InfoRow(label: "Last Check-In:", value: "3 days ago")
                            }
                            .padding()
                            .background(AppColors.backgroundSecondary)
                            .cornerRadius(12)
                            
                            // Logging Options
                            VStack(alignment: .leading, spacing: 15) {
                                ForEach(LoggingOption.allCases, id: \.self) { option in
                                    LoggingOptionRow(
                                        title: option.rawValue,
                                        isSelected: selectedLoggingOption == option
                                    ) {
                                        selectedLoggingOption = option
                                    }
                                }
                            }
                            .padding(.horizontal, 5)
                            
                            Spacer().frame(height: 20)
                            
                            BalleriaButton(title: "Continue", style: .primary) {
                                showConfirmationSheet = true
                            }
                        }
                        .padding(.vertical, 10)
                    }
                    .padding(.horizontal, 24)
                    .offset(y: -40)
                    
                    Spacer()
                }
            }
        }
        .background(AppColors.primary.ignoresSafeArea())
        .sheet(isPresented: $showConfirmationSheet) {
            Group {
                switch selectedLoggingOption {
                case .cartridge:
                    CartridgeReplacementView(isPresented: $showConfirmationSheet)
                case .cleaning:
                    CleaningConfirmationView(isPresented: $showConfirmationSheet)
                case .battery:
                    BatteryReplacementView(isPresented: $showConfirmationSheet)
                }
            }
            .presentationDetents([.medium, .large])
        }
    }
}

// MARK: - Logging Option Row
struct LoggingOptionRow: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Circle()
                    .stroke(AppColors.primary, lineWidth: 2)
                    .frame(width: 22, height: 22)
                    .overlay(
                        Circle()
                            .fill(isSelected ? AppColors.primary : Color.clear)
                            .frame(width: 12, height: 12)
                    )
                
                Text(title)
                    .font(AppFonts.medium(size: 14))
                    .foregroundColor(isSelected ? AppColors.primary : AppColors.textPrimary)
                
                Spacer()
            }
        }
    }
}

#Preview {
    DeviceDetectedView(onContinue: {}, onBack: {})
}
