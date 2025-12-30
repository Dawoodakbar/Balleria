import SwiftUI

// MARK: - Cartridge Replacement View
//struct CartridgeReplacementView: View {
//    @Binding var isPresented: Bool
//    @State private var replacementConfirmed = true
//    @State private var note = "Used vanilla refill."
//    @State private var showImagePicker = false
//    
//    var body: some View {
//        VStack(spacing: 0) {
//            // Handle
//            Capsule()
//                .fill(Color.gray.opacity(0.3))
//                .frame(width: 40, height: 5)
//                .padding(.top, 12)
//            
//            // Header
//            HStack {
//                Spacer()
//                Text("Confirm Cartridge Replacement")
//                    .font(AppFonts.bold(size: 18))
//                    .foregroundColor(AppColors.primary)
//                Spacer()
//                Button(action: { isPresented = false }) {
//                    Image(systemName: "xmark")
//                        .font(.system(size: 16, weight: .medium))
//                        .foregroundColor(.gray)
//                }
//            }
//            .padding(.top, 20)
//            .padding(.horizontal)
//            
//            ScrollView {
//                VStack(alignment: .leading, spacing: 20) {
//                    // Replacement Confirmed
//                    VStack(alignment: .leading, spacing: 10) {
//                        Text("Replacement Confirmed?")
//                            .font(AppFonts.semiBold(size: 14))
//                            .foregroundColor(AppColors.textPrimary)
//                        
//                        HStack(spacing: 30) {
//                            RadioButton(title: "Yes", isSelected: replacementConfirmed) {
//                                replacementConfirmed = true
//                            }
//                            RadioButton(title: "No", isSelected: !replacementConfirmed) {
//                                replacementConfirmed = false
//                            }
//                        }
//                    }
//                    
//                    // Upload Image
//                    VStack(alignment: .leading, spacing: 10) {
//                        Text("Upload Image")
//                            .font(AppFonts.semiBold(size: 14))
//                            .foregroundColor(AppColors.textPrimary)
//                        
//                        ImageUploadPlaceholder(onTap: { showImagePicker = true })
//                    }
//                    
//                    // Add Note
//                    VStack(alignment: .leading, spacing: 10) {
//                        Text("Add Note")
//                            .font(AppFonts.semiBold(size: 14))
//                            .foregroundColor(AppColors.textPrimary)
//                        
//                        TextField("Add note here...", text: $note)
//                            .font(AppFonts.regular(size: 14))
//                            .padding()
//                            .background(AppColors.backgroundSecondary)
//                            .cornerRadius(10)
//                    }
//                }
//                .padding()
//            }
//            
//            // Submit Button
//            Button(action: { isPresented = false }) {
//                Text("Submit")
//                    .font(AppFonts.bold(size: 16))
//                    .foregroundColor(.white)
//                    .frame(maxWidth: .infinity)
//                    .frame(height: 50)
//                    .background(AppColors.primary)
//                    .cornerRadius(12)
//            }
//            .padding()
//        }
//        .background(Color.white)
//    }
//}

// MARK: - Battery Replacement View
//struct BatteryReplacementView: View {
//    @Binding var isPresented: Bool
//    @State private var replacementConfirmed = true
//    @State private var note = "Used rechargeable pack."
//    @State private var showImagePicker = false
//    
//    var body: some View {
//        VStack(spacing: 0) {
//            // Handle
//            Capsule()
//                .fill(Color.gray.opacity(0.3))
//                .frame(width: 40, height: 5)
//                .padding(.top, 12)
//            
//            // Header
//            HStack {
//                Spacer()
//                Text("Confirm Battery Replacement")
//                    .font(AppFonts.bold(size: 18))
//                    .foregroundColor(AppColors.primary)
//                Spacer()
//                Button(action: { isPresented = false }) {
//                    Image(systemName: "xmark")
//                        .font(.system(size: 16, weight: .medium))
//                        .foregroundColor(.gray)
//                }
//            }
//            .padding(.top, 20)
//            .padding(.horizontal)
//            
//            ScrollView {
//                VStack(alignment: .leading, spacing: 20) {
//                    // Replacement Confirmed
//                    VStack(alignment: .leading, spacing: 10) {
//                        Text("Replacement Confirmed?")
//                            .font(AppFonts.semiBold(size: 14))
//                            .foregroundColor(AppColors.textPrimary)
//                        
//                        HStack(spacing: 30) {
//                            RadioButton(title: "Yes", isSelected: replacementConfirmed) {
//                                replacementConfirmed = true
//                            }
//                            RadioButton(title: "No", isSelected: !replacementConfirmed) {
//                                replacementConfirmed = false
//                            }
//                        }
//                    }
//                    
//                    // Upload Image
//                    VStack(alignment: .leading, spacing: 10) {
//                        Text("Upload Image")
//                            .font(AppFonts.semiBold(size: 14))
//                            .foregroundColor(AppColors.textPrimary)
//                        
//                        ImageUploadPlaceholder(onTap: { showImagePicker = true })
//                    }
//                    
//                    // Add Note
//                    VStack(alignment: .leading, spacing: 10) {
//                        Text("Add Note")
//                            .font(AppFonts.semiBold(size: 14))
//                            .foregroundColor(AppColors.textPrimary)
//                        
//                        TextField("Add note here...", text: $note)
//                            .font(AppFonts.regular(size: 14))
//                            .padding()
//                            .background(AppColors.backgroundSecondary)
//                            .cornerRadius(10)
//                    }
//                }
//                .padding()
//            }
//            
//            // Submit Button
//            Button(action: { isPresented = false }) {
//                Text("Submit")
//                    .font(AppFonts.bold(size: 16))
//                    .foregroundColor(.white)
//                    .frame(maxWidth: .infinity)
//                    .frame(height: 50)
//                    .background(AppColors.primary)
//                    .cornerRadius(12)
//            }
//            .padding()
//        }
//        .background(Color.white)
//    }
//}

// MARK: - Cleaning Confirmation View
//struct CleaningConfirmationView: View {
//    @Binding var isPresented: Bool
//    @State private var cleaningConfirmed = true
//    @State private var note = "Regular maintenance."
//    @State private var showImagePicker = false
//    
//    var body: some View {
//        VStack(spacing: 0) {
//            // Handle
//            Capsule()
//                .fill(Color.gray.opacity(0.3))
//                .frame(width: 40, height: 5)
//                .padding(.top, 12)
//            
//            // Header
//            HStack {
//                Spacer()
//                Text("Confirm Cleaning")
//                    .font(AppFonts.bold(size: 18))
//                    .foregroundColor(AppColors.primary)
//                Spacer()
//                Button(action: { isPresented = false }) {
//                    Image(systemName: "xmark")
//                        .font(.system(size: 16, weight: .medium))
//                        .foregroundColor(.gray)
//                }
//            }
//            .padding(.top, 20)
//            .padding(.horizontal)
//            
//            ScrollView {
//                VStack(alignment: .leading, spacing: 20) {
//                    // Cleaning Confirmed
//                    VStack(alignment: .leading, spacing: 10) {
//                        Text("Replacement Confirmed?")
//                            .font(AppFonts.semiBold(size: 14))
//                            .foregroundColor(AppColors.textPrimary)
//                        
//                        HStack(spacing: 30) {
//                            RadioButton(title: "Yes", isSelected: cleaningConfirmed) {
//                                cleaningConfirmed = true
//                            }
//                            RadioButton(title: "No", isSelected: !cleaningConfirmed) {
//                                cleaningConfirmed = false
//                            }
//                        }
//                    }
//                    
//                    // Upload Image
//                    VStack(alignment: .leading, spacing: 10) {
//                        Text("Upload Image")
//                            .font(AppFonts.semiBold(size: 14))
//                            .foregroundColor(AppColors.textPrimary)
//                        
//                        ImageUploadPlaceholder(onTap: { showImagePicker = true })
//                    }
//                    
//                    // Add Note
//                    VStack(alignment: .leading, spacing: 10) {
//                        Text("Add Note")
//                            .font(AppFonts.semiBold(size: 14))
//                            .foregroundColor(AppColors.textPrimary)
//                        
//                        TextField("Add note here...", text: $note)
//                            .font(AppFonts.regular(size: 14))
//                            .padding()
//                            .background(AppColors.backgroundSecondary)
//                            .cornerRadius(10)
//                    }
//                }
//                .padding()
//            }
//            
//            // Submit Button
//            Button(action: { isPresented = false }) {
//                Text("Submit")
//                    .font(AppFonts.bold(size: 16))
//                    .foregroundColor(.white)
//                    .frame(maxWidth: .infinity)
//                    .frame(height: 50)
//                    .background(AppColors.primary)
//                    .cornerRadius(12)
//            }
//            .padding()
//        }
//        .background(Color.white)
//    }
//}

// MARK: - Image Upload Placeholder
struct ImageUploadPlaceholder: View {
    var onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            ZStack(alignment: .topTrailing) {
                Image(systemName: "photo.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 50)
                    .foregroundColor(.gray.opacity(0.5))
                    .frame(width: 80, height: 80)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                
                Image(systemName: "pencil.circle.fill")
                    .font(.system(size: 20))
                    .foregroundColor(AppColors.primary)
                    .offset(x: 8, y: -8)
            }
        }
    }
}

// MARK: - Radio Button
struct RadioButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Circle()
                    .stroke(AppColors.primary, lineWidth: 2)
                    .frame(width: 20, height: 20)
                    .overlay(
                        Circle()
                            .fill(isSelected ? AppColors.primary : Color.clear)
                            .frame(width: 10, height: 10)
                    )
                Text(title)
                    .font(AppFonts.regular(size: 14))
                    .foregroundColor(.black)
            }
        }
    }
}

// MARK: - Issue Report Popup
//struct IssueReportPopup: View {
//    @Binding var isPresented: Bool
//    @State private var selectedIssueType = "No refill available"
//    @State private var details = ""
//    
//    var body: some View {
//        VStack(spacing: 0) {
//            // Handle
//            Capsule()
//                .fill(Color.gray.opacity(0.3))
//                .frame(width: 40, height: 5)
//                .padding(.top, 12)
//            
//            // Header
//            HStack {
//                Spacer()
//                Text("Report an Issue")
//                    .font(AppFonts.bold(size: 18))
//                    .foregroundColor(AppColors.primary)
//                Spacer()
//                Button(action: { isPresented = false }) {
//                    Image(systemName: "xmark")
//                        .font(.system(size: 16, weight: .medium))
//                        .foregroundColor(.gray)
//                }
//            }
//            .padding(.top, 20)
//            .padding(.horizontal)
//            
//            VStack(alignment: .leading, spacing: 20) {
//                // Issue Type
//                VStack(alignment: .leading, spacing: 10) {
//                    Text("Issue Type")
//                        .font(AppFonts.semiBold(size: 14))
//                        .foregroundColor(AppColors.textPrimary)
//                    
//                    Menu {
//                        ForEach(MockData.issueTypes, id: \.self) { type in
//                            Button(type) {
//                                selectedIssueType = type
//                            }
//                        }
//                    } label: {
//                        HStack {
//                            Text(selectedIssueType)
//                                .font(AppFonts.regular(size: 14))
//                                .foregroundColor(.black)
//                            Spacer()
//                            Image(systemName: "chevron.down")
//                                .font(.system(size: 12))
//                                .foregroundColor(.gray)
//                        }
//                        .padding()
//                        .background(Color.white)
//                        .cornerRadius(10)
//                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.2)))
//                    }
//                }
//                
//                // Add Details
//                VStack(alignment: .leading, spacing: 10) {
//                    Text("Add Details")
//                        .font(AppFonts.semiBold(size: 14))
//                        .foregroundColor(AppColors.textPrimary)
//                    
//                    ZStack(alignment: .topLeading) {
//                        TextEditor(text: $details)
//                            .font(AppFonts.regular(size: 14))
//                            .frame(height: 100)
//                            .padding(8)
//                            .background(AppColors.backgroundSecondary)
//                            .cornerRadius(10)
//                        
//                        if details.isEmpty {
//                            Text("Type here...")
//                                .font(AppFonts.regular(size: 14))
//                                .foregroundColor(Color.gray.opacity(0.5))
//                                .padding(.horizontal, 12)
//                                .padding(.vertical, 16)
//                                .allowsHitTesting(false)
//                        }
//                    }
//                }
//            }
//            .padding()
//            
//            // Submit Button
//            Button(action: { isPresented = false }) {
//                Text("Submit issue")
//                    .font(AppFonts.bold(size: 16))
//                    .foregroundColor(.white)
//                    .frame(maxWidth: .infinity)
//                    .frame(height: 50)
//                    .background(AppColors.primary)
//                    .cornerRadius(12)
//            }
//            .padding()
//        }
//        .background(Color.white)
//    }
//}
