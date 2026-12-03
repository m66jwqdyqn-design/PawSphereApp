//
//  BookingDetailView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad 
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
                .foregroundColor(primaryGreen)
                .frame(maxWidth: .infinity)
                .padding()
                .background(background)
                .cornerRadius(15)
                
                VStack(alignment: .leading, spacing: 15){
                    Text("Booking Information")
                        .font(.title2)
                        .bold()
                    
                    Text("Pet: \(booking.pet.petName)")
                    Text("Service: \(booking.service.serviceName)")
                    Text("AED \(booking.service.servicePrice, specifier: "%.2f")")
                    Text(booking.bookingDate, style: .date)
                    Text(booking.bookingDate, style: .time)
                    Text("Notes: \(booking.bookingNotes)")
                }

                .foregroundColor(primaryGreen)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(cardColor)
                .cornerRadius(15)
                
                VStack(alignment: .leading, spacing: 15){
                    Text("Change Status")
                        .font(.title2)
                        .bold()
                        .foregroundColor(primaryGreen)
                    
                    Button{
                        booking.bookingStatus = "Confirmed"
                    }label: {
                        HStack{
                            Image(systemName: "calendar")
                            Text("Confirmed")
                               Spacer()
                            if booking.bookingStatus == "Confirmed"{
                                Image(systemName: "checkmark")
                            }
                        }
                        .foregroundColor(.blue)
                    }
                    
                    Button{
                        booking.bookingStatus = "Completed"
                    }label: {
                        HStack{
                            Image(systemName: "calendar")
                            Text("Completed")
                               Spacer()
                            if booking.bookingStatus == "Completed"{
                                Image(systemName: "checkmark.circle")
                            }
                        }
                        .foregroundColor(.green)
                    }
                    
                    Button{
                        booking.bookingStatus = "Cancelled"
                    }label: {
                        HStack{
                            Image(systemName: "calendar")
                            Text("Cancelled")
                               Spacer()
                            if booking.bookingStatus == "Cancelled"{
                                Image(systemName: "xmark.circle")
                            }
                        }
                        .foregroundColor(.red)
                    }
                }
                .padding()
                .background(cardColor)
                .cornerRadius(15)
            }
            .padding()
        }
        .navigationTitle("Booking Details")
        .tint(primaryGreen)
        
        .toolbar{
            ToolbarItem(placement: .navigationBarTrailing){
                NavigationLink(destination: EditBookingView(booking: booking)){
                    HStack(spacing: 3){
                        Image(systemName: "pencil")
                        Text("Edit")
                    }
                }
            }
        }
        }
        

    }

