//
//  MyPetsView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 29/11/2026.
//

import SwiftUI
import SwiftData

struct MyPetsView: View {

    @Environment(\.modelContext) private var modelContext

    @AppStorage("isDarkMode") private var isDarkMode = false
    @AppStorage("loggedInEmail") private var loggedInEmail = ""

    @Query private var pets: [Pet]

    @State private var selctedType = "All"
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

    var myPets: [Pet] {
        pets.filter {
            $0.user.email.lowercased() == loggedInEmail &&
            (selctedType == "All" || $0.petType == selctedType)
        }
    }

    var body: some View {

        List {
            Picker("Pet Type", selection: $selctedType) {
                Text("All").tag("All")
                Text("Cat").tag("Cat")
                Text("Dog").tag("Dog")
                Text("Bird").tag("Bird")
                Text("Other").tag("Other")
            }
            .pickerStyle(.segmented)
            .listRowBackground(background)
            
            if myPets.isEmpty {

                Text("No pets found in this category")
                    .foregroundColor(.secondary)
                    .listRowBackground(cardColor)

            } else {

                ForEach(myPets) { pet in

                    NavigationLink(destination: PetDetailView(pet: pet)) {

                        HStack(spacing: 15) {

                            Image(systemName:
                                    pet.petType == "Cat" ? "cat.fill":
                                    pet.petType == "Dog" ? "dog.fill":
                                    pet.petType == "Bird" ? "bird.fill": "pawprint.fill"
                            )
                                .font(.system(size: 30))
                                .foregroundColor(primaryGreen)

                            VStack(alignment: .leading, spacing: 5) {

                                Text(pet.petName)
                                    .font(.headline)
                                    .foregroundColor(primaryGreen)

                                Text(pet.petType)
                                    .foregroundColor(.gray)

                                Text(pet.petBreed)
                                    .foregroundColor(.gray)

                                Text("\(pet.petAge) years old")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding(.vertical, 10)
                    }
                    .listRowBackground(cardColor)
                }
                .onDelete { indexSet in

                    let currentPets = myPets

                    for index in indexSet {
                        modelContext.delete(currentPets[index])
                    }
                }
            }
        }
        .navigationTitle("My Pets")
        .scrollContentBackground(.hidden)
        .background(background)
        .toolbar {

            ToolbarItem(placement: .topBarTrailing) {

                NavigationLink(destination: AddPetView()) {

                    Image(systemName: "plus")
                        .foregroundColor(primaryGreen)
                }
            }
        }
    }
}

#Preview {
    MyPetsView()
}
