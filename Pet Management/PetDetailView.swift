//
//  PetDetailView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 01/12/2026.
//

import SwiftUI
import SwiftData

struct PetDetailView: View {
    let pet: Pet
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
        ZStack {
            background
                .ignoresSafeArea()
            ScrollView {
                VStack(spacing: 10) {
                    Image(systemName: "pawprint")
                        .font(.system(size: 60))
                    Text(pet.petName)
                        .font(.largeTitle)
                        .bold()
                    
                    Text(pet.petBreed)
                }
                .foregroundColor(primaryGreen)
                .frame(maxWidth: .infinity)
                .padding()
                .background(cardColor)
                .cornerRadius(15)
                
                VStack(alignment: .leading, spacing: 15) {
                    Text("Name: \(pet.petName)")
                    Text("Type: \(pet.petType)")
                    Text("Gender: \(pet.gender)")
                    Text("Breed: \(pet.petBreed)")
                    Text("Age: \(pet.petAge)")
                    Text("Weight \(pet.petWeight, specifier: "%.1f") kg")
                }
                .foregroundColor(primaryGreen)
                .frame(maxWidth: .infinity)
                .padding()
                .background(cardColor)
                .cornerRadius(15)
                
                VStack(alignment: .leading, spacing: 15) {
                    Text("Description")
                        .font(.title2)
                        .bold()
                    Text(pet.petDescription)
                    
                }
                .foregroundColor(primaryGreen)
                .frame(maxWidth: .infinity)
                .padding()
                .background(cardColor)
                .cornerRadius(15)
            }
            .padding()
        }
        .navigationTitle("Pet Detail")
        .tint(primaryGreen)
    }
}
