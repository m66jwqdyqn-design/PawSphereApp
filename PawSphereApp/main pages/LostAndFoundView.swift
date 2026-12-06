//
//  LostAndFoundView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 29/11/2026.
//

import SwiftUI
import SwiftData

struct LostAndFoundView: View {
    @Environment(\.modelContext) private var modelContext

    @Query private var lostPets: [LostPet]

    @AppStorage("isDarkMode") private var isDarkMode = false
    @State private var searchText = ""
    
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
    var filteredPets: [LostPet] {
        if searchText.isEmpty {
            return lostPets
        }
        var result: [LostPet] = []
        for pet in lostPets {
            if pet.emirate.lowercased().contains(searchText.lowercased()) {
                result.append(pet)
            }
        }
        return result
    }
    var body: some View {
        NavigationStack {

            VStack (spacing: 10){
                    Text("Lost & Found")
                    .font(.system(.largeTitle,design: .serif))
                    .bold()
                    .foregroundStyle(primaryGreen)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                HStack{
                    Image(systemName: "magnifyingglass")
                    TextField("Search by emirate", text: $searchText)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .disableAutocorrection(true)
                        .foregroundColor(.primary)
                    if !searchText.isEmpty {
                        Button{
                            searchText = ""
                        }label: {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundStyle(.gray)
                        }
                    }
                }
                .padding(10)
                .background(cardColor)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.horizontal)
                
                if lostPets.isEmpty {
                    Text("No Lost Pets Found")
                        .font(.system(size: 15))
                        .foregroundStyle(.gray)
                }else if filteredPets.isEmpty {
                    Text("No Lost Pets Found in \"\(searchText)\"")
                        .font(.system(size: 15))
                        .foregroundStyle(.gray)
                }
                List{
                    ForEach(lostPets) { pet in
                        NavigationLink(destination: LostPetDetailView(pet: pet)) {
                            HStack {
                                if pet.petType == "Cat" {

                                    Image(systemName: "cat.fill")
                                        .font(.title2)
                                        .foregroundStyle(primaryGreen)

                                } else if pet.petType == "Dog" {

                                    Image(systemName: "dog.fill")
                                        .font(.title2)
                                        .foregroundStyle(primaryGreen)

                                } else if pet.petType == "Bird" {

                                    Image(systemName: "bird.fill")
                                        .font(.title2)
                                        .foregroundStyle(primaryGreen)

                                } else {

                                    Image(systemName: "pawprint.fill")
                                        .font(.title2)
                                        .foregroundStyle(primaryGreen)
                                }
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(pet.petType)
                                        .font(.caption)
                                        .foregroundStyle(.gray)
                                    Text("\(pet.area), \(pet.emirate)")
                                        .font(.caption)
                                        .foregroundStyle(.gray)
                                }
                                Spacer()
                                VStack(alignment: .trailing, spacing: 4) {
                                    Text(pet.lastSeenDate.formatted(
                                        date: .abbreviated,
                                        time: .omitted
                                        ))
                                    .font(.caption)
                                    .foregroundStyle(primaryGreen)
                                    
                                    Text(pet.isFound ? "Found " : "Lost")
                                        .font(.caption)
                                        .fontWeight(.medium)
                                        .foregroundStyle(pet.isFound ? .green : .red)
                                }
                            }
                            .padding(.vertical)
                        }
                        .listRowBackground(cardColor)
                    }
                    .onDelete(perform: delete)
                }
                .scrollContentBackground(.hidden)
                Text("Swipe left to remove a report.")
                                    .font(.footnote)
                                    .foregroundStyle(.gray)
                HStack(spacing: 16){
                    NavigationLink(destination: AddLostPetView()){
                        
                        Label("Report Lost pet", systemImage: "plus")
                            .frame(maxWidth: .infinity)
                    }
                         .buttonStyle(.borderedProminent)
                         .tint(primaryGreen)
                         .clipShape(Capsule())
                    
                    
                }
                .padding(.horizontal)
                .padding(.bottom, 12)
                }
            .background(background.ignoresSafeArea())
            .navigationBarHidden(true)
        }
    }
    private func delete(at offsets: IndexSet) {

            for index in offsets {

                modelContext.delete(lostPets[index])
            }
        }
    }

