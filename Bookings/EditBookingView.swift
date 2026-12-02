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
        ZStack {
            background
                .ignoresSafeArea()
            ScrollView {
                VStack(spacing: 12) {
                    Image(systemName: "calendar")
                        .font(.system(size: 45))
                    Text(booking.service.serviceName)
                        .font(.title2)
                        .bold()
                    Text(booking.pet.petName)
                }
                .foregroundColor(primaryGreen)
                .frame(maxWidth: .infinity)
                .padding()
                .background(lightGreen)
                .cornerRadius(15)
                
                VStack(alignment: .leading, spacing: 15){
                    DatePicker(
                        "Appointment",
                        selection: $booking.bookingDate,
                        in: Date()...,
                        displayedComponents: [.date, .hourAndMinute]
                    )
                }
                .foregroundColor(primaryGreen)
                .padding()
                .background(cardColor)
                .cornerRadius(15)
                
                VStack(alignment: .leading, spacing: 15) {
                    Text("Notes")
                        .font(.title2)
                        .bold()
                    TextField("Enter notes",text: $booking.bookingNotes)
                        .padding()
                        .background(background)
                        .cornerRadius(10)
                }
                .foregroundColor(primaryGreen)
                .padding()
                .background(cardColor)
                .cornerRadius(15)
                
                Button{
                    dismiss()
                }label: {
                    Text("Save Changes")
                        .bold()
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(primaryGreen)
                        .cornerRadius(15)
                }
            }
            .padding()
        }
        .navigationBarTitle("Edit Booking")
        .tint(primaryGreen)
    }
        
}
