//
//  BookingsView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad 
//

import SwiftUI
import SwiftData

struct BookingsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var abooking: [Booking]
    @AppStorage("isDarkMode") private var isDarkMode = false
    @AppStorage("loggedInEmail") private var loggedInEmail = ""
    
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
    var cardColor: Color {
        isDarkMode
        ? Color(red: 0.82, green: 0.78, blue: 0.73)
        : .white
    }
    var mybookings: [Booking] {
        var result: [Booking] = []
        for booking in abooking {
            if booking.pet.user.email.lowercased() == loggedInEmail {
                result.append(booking)
            }
        }
        return result
          }
    var body: some View {
        NavigationStack{
            ZStack {
                background
                    .ignoresSafeArea()
                VStack(alignment: .leading){
                    Text("Bookings")
                        .foregroundColor(primaryGreen)
                        .font(.system(.largeTitle, design: .serif))
                        .bold()
                        .padding(.leading, 20)
                    List{
                        if mybookings.isEmpty {
                            Text("You have no bookings found")
                                .foregroundColor(.secondary)
                                .listRowBackground(cardColor)
                        }else {
                            ForEach(mybookings) { booking in
                                NavigationLink(destination: BookingDetailView(booking: booking)){
                                    HStack(spacing: 15){
                                        Image(systemName: "calendar")
                                            .font(.system(size: 30))
                                            .foregroundColor(primaryGreen)
                                        VStack(alignment: .leading, spacing: 8){
                                            Text(booking.service.serviceName)
                                                .font(.headline)
                                                .foregroundColor(primaryGreen)
                                            
                                            Text(booking.pet.petName)
                                                .foregroundColor(primaryGreen)
                                            
                                            Text(booking.bookingDate, style: .date)
                                            Text(booking.bookingDate, style: .time)
                                                .font(.caption)
                                            Text(booking.bookingStatus)
                                                .foregroundColor(
                                                    booking.bookingStatus == "Completed" ? .green :
                                                        
                                                        booking.bookingStatus == "Cancelled" ? .red :
                                                        
                                                        booking.bookingStatus == "Confirmed" ? .blue : .orange
                                                    
                                                )
                                        }
                                    }
                                    .padding(.vertical, 10)
                                }
                                .listRowBackground(cardColor)
                            }
                            
                        }
                    }
                    .scrollContentBackground(.hidden)
                }
            }
            .tint(primaryGreen)
        }
    }
}
            
