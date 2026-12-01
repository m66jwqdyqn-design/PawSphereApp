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
                
                 }
            .navigationTitle("Bookings")
        }
    }
}

#Preview {
    BookingsView()
}
