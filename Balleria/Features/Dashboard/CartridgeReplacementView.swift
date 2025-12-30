//
//  CartridgeReplacementView.swift
//  Balleria
//
//  Created by Dawood on 29/12/2025.
//


import SwiftUI

// MARK: - Cartridge Replacement View
struct CartridgeReplacementView: View {
    @Binding var isPresented: Bool
    
    var body: some View {
        VStack(spacing: 20) {
            // Handle bar
            RoundedRectangle(cornerRadius: 3)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 5)
                .padding(.top, 10)
            
            VStack(spacing: 20) {
                Image(systemName: "air.purifier")
                    .font(.system(size: 60))
                    .foregroundColor(AppColors.primary)
                
                Text("Cartridge Replacement")
                    .font(AppFonts.bold(size: 20))
                    .foregroundColor(AppColors.primary)
                
                Text("Please confirm that you have replaced the fragrance cartridge.")
                    .font(AppFonts.regular(size: 14))
                    .foregroundColor(AppColors.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                VStack(spacing: 12) {
                    Button(action: { isPresented = false }) {
                        Text("Mark As Replaced")
                            .font(AppFonts.bold(size: 16))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(AppColors.primary)
                            .cornerRadius(25)
                    }
                    
                    Button(action: { isPresented = false }) {
                        Text("Cancel")
                            .font(AppFonts.semiBold(size: 16))
                            .foregroundColor(AppColors.primary)
                    }
                }
                .padding(.horizontal)
            }
            .padding()
            
            Spacer()
        }
        .background(Color.white)
    }
}

// MARK: - Battery Replacement View
struct BatteryReplacementView: View {
    @Binding var isPresented: Bool
    
    var body: some View {
        VStack(spacing: 20) {
            // Handle bar
            RoundedRectangle(cornerRadius: 3)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 5)
                .padding(.top, 10)
            
            VStack(spacing: 20) {
                Image(systemName: "battery.100.bolt")
                    .font(.system(size: 60))
                    .foregroundColor(AppColors.primary)
                
                Text("Battery Replacement")
                    .font(AppFonts.bold(size: 20))
                    .foregroundColor(AppColors.primary)
                
                Text("Please confirm that you have replaced the battery.")
                    .font(AppFonts.regular(size: 14))
                    .foregroundColor(AppColors.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                VStack(spacing: 12) {
                    Button(action: { isPresented = false }) {
                        Text("Mark As Replaced")
                            .font(AppFonts.bold(size: 16))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(AppColors.primary)
                            .cornerRadius(25)
                    }
                    
                    Button(action: { isPresented = false }) {
                        Text("Cancel")
                            .font(AppFonts.semiBold(size: 16))
                            .foregroundColor(AppColors.primary)
                    }
                }
                .padding(.horizontal)
            }
            .padding()
            
            Spacer()
        }
        .background(Color.white)
    }
}

// MARK: - Cleaning Confirmation View
struct CleaningConfirmationView: View {
    @Binding var isPresented: Bool
    
    var body: some View {
        VStack(spacing: 20) {
            // Handle bar
            RoundedRectangle(cornerRadius: 3)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 5)
                .padding(.top, 10)
            
            VStack(spacing: 20) {
                Image(systemName: "sparkles")
                    .font(.system(size: 60))
                    .foregroundColor(AppColors.primary)
                
                Text("Cleaning Confirmation")
                    .font(AppFonts.bold(size: 20))
                    .foregroundColor(AppColors.primary)
                
                Text("Please confirm that you have completed the cleaning task.")
                    .font(AppFonts.regular(size: 14))
                    .foregroundColor(AppColors.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                VStack(spacing: 12) {
                    Button(action: { isPresented = false }) {
                        Text("Mark As Cleaned")
                            .font(AppFonts.bold(size: 16))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(AppColors.primary)
                            .cornerRadius(25)
                    }
                    
                    Button(action: { isPresented = false }) {
                        Text("Cancel")
                            .font(AppFonts.semiBold(size: 16))
                            .foregroundColor(AppColors.primary)
                    }
                }
                .padding(.horizontal)
            }
            .padding()
            
            Spacer()
        }
        .background(Color.white)
    }
}

// MARK: - Issue Report Popup
struct IssueReportPopup: View {
    @Binding var isPresented: Bool
    @State private var issueDescription = ""
    
    var body: some View {
        VStack(spacing: 20) {
            // Handle bar
            RoundedRectangle(cornerRadius: 3)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 5)
                .padding(.top, 10)
            
            VStack(spacing: 20) {
                Text("Report Issue")
                    .font(AppFonts.bold(size: 20))
                    .foregroundColor(AppColors.primary)
                
                TextEditor(text: $issueDescription)
                    .font(AppFonts.regular(size: 14))
                    .frame(height: 120)
                    .padding(8)
                    .background(AppColors.inputBackground)
                    .cornerRadius(10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    )
                
                VStack(spacing: 12) {
                    Button(action: { isPresented = false }) {
                        Text("Submit Report")
                            .font(AppFonts.bold(size: 16))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(AppColors.primary)
                            .cornerRadius(25)
                    }
                    
                    Button(action: { isPresented = false }) {
                        Text("Cancel")
                            .font(AppFonts.semiBold(size: 16))
                            .foregroundColor(AppColors.primary)
                    }
                }
            }
            .padding()
            
            Spacer()
        }
        .background(Color.white)
    }
}

#Preview {
    VStack {
        Text("Preview")
    }
    .sheet(isPresented: .constant(true)) {
        CartridgeReplacementView(isPresented: .constant(true))
            .presentationDetents([.medium])
    }
}