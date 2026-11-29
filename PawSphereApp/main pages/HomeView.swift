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
    @Query private var pets: [Pet]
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
