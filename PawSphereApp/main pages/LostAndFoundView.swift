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
        NavigationStack {

            VStack (spacing: 10){
                    Text("Lost & Found")
                    .font(.system(.largeTitle,design: .serif))
                    .bold()
                    .foregroundStyle(primaryGreen)
                    .frame(minWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                list{
                    ForEach(lostPets) { pet in
                        NavigationLink(destination: PetDetailView(pet: pet)) {
                            HStack {
                                Image(systemName: "pawprint.fill")
                                    .font(.title2)
                                    .foregroundStyle(primaryGreen)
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
                Text("Swipe left to remove a report.")
                                    .font(.footnote)
                                    .foregroundStyle(.gray)

                }
            
            .navigationTitle("Lost & Found")
        }
    }
}

#Preview {
    LostAndFoundView()
}
