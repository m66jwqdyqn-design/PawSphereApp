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

        @AppStorage("loggedInEmail") private var loggedInEmail = ""

        @Query private var pets: [Pet]
var myPets: [Pet] {
    pets.filter{
        $0.user.email.lowercased() == loggedInEmail
    }
    }
    var body: some View {
        List{
            if myPets.isEmpty {
                Text("You have no pets yet. Add a pet to get started!")
                    .foregroundColor(.secondary)
            } else {
                ForEach(myPets) { pet in
                    NavigationLink(destination: PetDetailView(pet: pet)) {
                        HStack (spacing: 15){
                            Image(systemName: "pawprint.fill")
                                .font(.system(size: 30))
                                .foregroundColor(Color("PrimaryColor"))
                            VStack(alignment: .leading, spacing: 5) {
                                Text(pet.petName)
                                    .font(.headline)
                                    .foregroundColor(Color("PrimaryColor"))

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
                    }
                .onDelete { indexSet in

                    for index in indexSet {
                        modelContext.delete(myPets[index])
                    }
                }
                            }
                        }
                        .navigationTitle("My Pets")
                        .scrollContentBackground(.hidden)
                        .background(Color("backgroundColor"))
                        .toolbar {

                            ToolbarItem(placement: .topBarTrailing) {

                                NavigationLink(destination: AddPetView()) {

                                    Image(systemName: "plus")
                                        .foregroundColor(Color("PrimaryColor"))
                                }
                            }
                        }
                    }
                }

                #Preview {
                    MyPetsView()
                }
