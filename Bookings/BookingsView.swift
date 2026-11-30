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
