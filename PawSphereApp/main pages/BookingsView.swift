//
//  BookingsView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 29/11/2026.
//

import SwiftUI
import SwiftData

struct BookingsView: View {

    var body: some View {
        NavigationStack {
            ZStack {
                Color("backgroundColor")
                    .ignoresSafeArea()

                VStack {
                    Text("Bookings")
                }
            }
            .navigationTitle("Bookings")
        }
    }
}

#Preview {
    BookingsView()
}
