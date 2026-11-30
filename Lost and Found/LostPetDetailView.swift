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
            if pet.petType == "Cat" {

                Image(systemName: "cat.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(primaryGreen)

            } else if pet.petType == "Dog" {

                Image(systemName: "dog.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(primaryGreen)

            } else if pet.petType == "Bird" {

                Image(systemName: "bird.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(primaryGreen)

            } else {

                Image(systemName: "pawprint.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(primaryGreen)
            }

                        Text(pet.petName)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(primaryGreen)

                        Text("Pet Type: \(pet.petType)")
                            .foregroundStyle(primaryGreen)

                        Text("Emirate: \(pet.emirate)")
                            .foregroundStyle(primaryGreen)

                        Text("Area: \(pet.area)")
                            .foregroundStyle(primaryGreen)

                        Text("Last Seen: \(pet.lastSeenDate.formatted(date: .abbreviated, time: .omitted))")
                            .foregroundStyle(primaryGreen)

                        Text("Description: \(pet.petDescription)")
                            .foregroundStyle(primaryGreen)

                        Text("Contact: \(pet.contactInfo)")
                            .foregroundStyle(primaryGreen)

                        Text("Report Date: \(pet.reportDate.formatted(date: .abbreviated, time: .omitted))")
                            .foregroundStyle(primaryGreen)

            Toggle(isOn: $pet.isFound) {
                
                Text("Is Found")
                    .foregroundStyle(primaryGreen)
            }
            .tint(primaryGreen)
Text(pet.isFound ? "Found" : "Not Found")
            .foregroundStyle(
                pet.isFound ? .green : .red
            )
        }
        .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(background.ignoresSafeArea())
                .navigationTitle("Pet Details")
        
    }
    
}

