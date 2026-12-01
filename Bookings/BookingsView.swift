//
//  BookingsView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 29/11/2026.
//

import SwiftUI
import SwiftData

struct BookingsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var abooking: [Booking]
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
                Color("backgroundColor")
                    .ignoresSafeArea()
                ScrollView {
                    
                
                VStack {
                    
                    List {
                        ForEach(abooking) { Booking in
                            
                        }
                    }
                }
            } }
            .navigationTitle("Bookings")
        }
    }
}

#Preview {
    BookingsView()
}
