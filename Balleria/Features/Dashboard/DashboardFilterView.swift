//
//  DashboardFilterView.swift
//  Balleria
//
//  Created by Dawood on 29/12/2025.
//


import SwiftUI

struct DashboardFilterView: View {
    @Environment(\.dismiss) var dismiss
    @State private var selectedLocations: Set<String> = ["Floor 1"]
    @State private var selectedDeviceTypes: Set<String> = ["AirSeat"]
    @State private var selectedStatuses: Set<String> = ["Healthy"]
    @State private var selectedRooms: Set<String> = ["Room-102"]
    
    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 0) {
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        FilterSection(
                            title: "Location",
                            options: ["Floor 1", "Floor 2"],
                            selected: $selectedLocations
                        )
                        
                        FilterSection(
                            title: "Device Type",
                            options: ["AirSeat", "AirCube"],
                            selected: $selectedDeviceTypes
                        )
                        
                        FilterSection(
                            title: "Status",
                            options: ["Healthy", "Service Due", "Offline"],
                            selected: $selectedStatuses
                        )
                        
                        FilterSection(
                            title: "Room no",
                            options: ["Room-102", "Room-103", "Room-104"],
                            selected: $selectedRooms
                        )
                    }
                    .padding(20)
                }
                
                // Apply Filter Button
                Button(action: { dismiss() }) {
                    Text("Apply Filter")
                        .font(AppFonts.semiBold(size: 16))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(AppColors.primary)
                        .cornerRadius(27)
                }
                .padding(20)
            }
            .navigationTitle("Filter")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(AppColors.textSecondary)
                    }
                }
            }
        }
    }
}

struct FilterSection: View {
    let title: String
    let options: [String]
    @Binding var selected: Set<String>
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(AppFonts.semiBold(size: 14))
                .foregroundColor(AppColors.textPrimary)
            
            VStack(spacing: 8) {
                ForEach(options, id: \.self) { option in
                    Button(action: {
                        if selected.contains(option) {
                            selected.remove(option)
                        } else {
                            selected.insert(option)
                        }
                    }) {
                        HStack {
                            Text(option)
                                .font(AppFonts.regular(size: 14))
                                .foregroundColor(AppColors.textPrimary)
                            
                            Spacer()
                            
                            Image(systemName: selected.contains(option) ? "checkmark.square.fill" : "square")
                                .font(.system(size: 20))
                                .foregroundColor(selected.contains(option) ? AppColors.primary : AppColors.textSecondary)
                        }
                        .padding(.vertical, 8)
                    }
                }
            }
        }
    }
}

#Preview {
    DashboardFilterView()
}