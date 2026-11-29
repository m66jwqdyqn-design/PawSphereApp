//
//  HomeView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 29/11/2026.
//

import SwiftUI
import SwiftData

struct HomeView: View {

    @AppStorage("username") private var username = "Pet Owner"
    @AppStorage("isDarkMode")private var isDarkMode = false
    @Query private var users: [User]
    @Query private var pets: [Pet]
    @Query(sort: \Booking.bookingDate) private var bookings: [Booking]
    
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
    var body: some View {
        NavigationStack {
            ZStack {
                Color("backgroundColor")
                    .ignoresSafeArea()

                VStack {
                    Text("Home")
                }
            }
            .navigationTitle("PawSphere")
        }
    }
}

#Preview {
    HomeView()
}
