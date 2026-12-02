//
//  EditBookingView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 29/11/2026.
//

import SwiftUI
import SwiftData

struct EditBookingView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    var background: Color {
        isDarkMode
        ? Color(red: 0.78, green: 0.74, blue: 0.66)
        : Color("backgroundColor")
    }

    var primaryGreen: Color {
        isDarkMode
        ? Color(red: 0.07, green: 0.22, blue: 0.18)
        : Color("PrimaryColor")
    }
    var lightGreen: Color {
        isDarkMode
        ? Color(red: 0.64, green: 0.68, blue: 0.59)
        : Color(red: 0.87, green: 0.88, blue: 0.82)
    }

    var peach: Color {
        isDarkMode
        ? Color(red: 0.74, green: 0.58, blue: 0.48)
        : Color(red: 0.92, green: 0.81, blue: 0.73)
    }

    var cardColor: Color {
        isDarkMode
        ? Color(red: 0.82, green: 0.78, blue: 0.73)
        : .white
    }
    @Bindable var booking: Booking

    var body: some View {
        Form{
            Section("Booking Information"){
                Text(booking.pet.petName)
                Text(booking.service.serviceName)
                Text("AED\(booking.service.servicePrice, specifier: "%.2f")")
                Text(booking.bookingStatus)
                
            }
            .listRowBackground(cardColor)
            
            Section("Edit Booking"){
                DatePicker("Booking Date",
                           selection: $booking.bookingDate,
                           in: Date()...)
            }
            .listRowBackground(cardColor)
            
            Section(""){
                Button("Save Changes"){
                    
                    dismiss()
                }
                .foregroundColor(primaryGreen)
            }
            .listRowBackground(cardColor)
            
        }
        .navigationTitle("Edit Booking")
        .scrollContentBackground(.hidden)
        .background(background)
        .tint(primaryGreen)
    }
}
