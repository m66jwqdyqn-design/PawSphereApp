//
//  BookingDetailView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 02/12/2026.
//

import SwiftUI
import SwiftData

struct BookingDetailView: View {

    var booking: Booking
    @AppStorage("isDarkMode") private var isDarkMode = false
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
    var cardColor: Color {
        isDarkMode
        ? Color(red: 0.82, green: 0.78, blue: 0.73)
        : .white
    }
    
    var body: some View {
        ZStack{
            background
                .ignoresSafeArea()
            ScrollView{
                VStack(spacing: 12) {
                    Image(systemName: "calendar")
                        .font(.system(size: 50))
                    Text(booking.service.serviceName)
                        .font(.title)
                        .bold()
                    Text(booking.pet.petName)
                    Text(booking.bookingStatus)
                        .bold()
                }
                
            }
        }
        
        }

    }

