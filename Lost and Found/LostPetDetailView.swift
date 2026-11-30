//
//  LostPetDetailView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 30/11/2026.
//

import SwiftUI
import SwiftData

struct LostPetDetailView: View {
    @Bindable var pet: LostPet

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
    var body: some View {
        VStack(spacing: 20) {
            
        }
    }
}
