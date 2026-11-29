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
    var body: some View {
        NavigationStack {
            ZStack {
                background
                    .ignoresSafeArea()
                ScrollView {
                    VStack {
                        HStack{
                            Text("PawSphere")
                                .foregroundColor(Color("PrimaryColor"))
                                .font(.system(.largeTitle, design: .serif))
                                .bold()
                            //nav
                        }
                        VStack(spacing: 5) {
                            Text("Hello, \(username)")
                                .foregroundColor(Color("PrimaryColor"))
                                .font(.system(.largeTitle, design: .serif))
                                .bold()
                            Text("A little care for every paw ")
                                .font(.system(size: 15))
                                .foregroundColor(.gray)

                            }
                            
                        }
                    }
                }
            }
            .navigationTitle("PawSphere")
        }
    }
}

#Preview {
    HomeView()
}
