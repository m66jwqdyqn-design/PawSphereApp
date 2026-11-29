//
//  Untitled.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 29/11/2026.
//

import SwiftUI
import MapKit

struct LocationView: View {

    var body: some View {
        NavigationStack {
            ZStack {
                Color("backgroundColor")
                    .ignoresSafeArea()

                VStack {
                    Text("Store Location")
                }
            }
            .navigationTitle("Location")
        }
    }
}

#Preview {
    LocationView()
}
