//
//  AddLostPetView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 30/11/2026.
//

import SwiftUI
import SwiftData

struct AddLostPetView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var petName: String = ""
    @State private var petType: String = "cat"
    @State private var emirate: String = "Dubai"
    @State private var area: String = ""
    @State private var lastSeenDate: Date = Date()
    @State private var petDescription: String = ""
    @State private var contactInfo: String = ""
    @State private var isFound: Bool = false
    @State private var showMissingAlert: Bool = false
    @State private var showSavedAlert: Bool = false
// Colors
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
        VStack {
            Text("Add Lost Pet")
                .font(.system(.largeTitle, design: .serif))
                .bold()
                .foregroundColor(primaryGreen)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
            
            Section("Pet Information"){
                
                TextField("Pet Name", text: $petName)
                    .padding()
                    .background(Color(.white))
                    .cornerRadius(18)
                        .overlay(RoundedRectangle(cornerRadius: 18)
                            .stroke(Color("PrimaryColor"), lineWidth: 1))
                
                Picker("Pet Type", selection: $petType) {
                    Text("Cat").tag("cat")
                    Text("Dog").tag("dog")
                    Text("Bird").tag("Bird")
                    Text("Other").tag("Other")
                    
                }
                .padding()
                .background(cardColor)
                .cornerRadius(18)
                    .overlay(RoundedRectangle(cornerRadius: 18)
                        .stroke(Color(primaryGreen), lineWidth: 1))
            }
            .listRowBackground(cardColor)
            
            Section("Last Seen Information") {
                Picker("Emirate", selection: $emirate){
                    Text("Dubai").tag( "Dubai")
                    Text("Abu Dhabi").tag( "Abu Dhabi")
                    Text("Ajman").tag( "Ajman")
                    Text("Sharjah").tag( "Sharjah")
                    Text("Ras al-Khaimah").tag( "Ras al-Khaimah")
                    Text("Fujairah").tag( "Fujairah")
                    Text("Umm Al Quwain").tag("Umm Al Quwain")
                }
                TextField("Area", text: $area)
                DatePicker("Last Seen Date", selection: $lastSeenDate, in: ...Date(),
                           displayedComponents: .date
                )
                TextField("Pet Description", text: $petDescription, axis: .vertical)
                .padding()
                .background(cardColor)
                .cornerRadius(18)
                    .overlay(RoundedRectangle(cornerRadius: 18)
                        .stroke(Color(primaryGreen), lineWidth: 1))
            }
            .listRowBackground(cardColor)
            
            Section("Pet Status"){
                Toggle(
                    isFound ? "Found" : "Not Found",
                    isOn: $isFound
                    
                )
                .tint(primaryGreen)
            }
            .listRowBackground(cardColor)
            
        }
        .scrollContentBackground(.hidden)
        .foregroundStyle(primaryGreen)
        .tint(primaryGreen)
        Button("Submit Report"){
            if petName.isEmpty ||
                               area.isEmpty ||
                               petDescription.isEmpty ||
                               contactInfo.isEmpty {

                               showMissingAlert = true

                           } else {

                               let report = LostPet(
                                   id: UUID(),
                                   user: nil,
                                   petName: petName,
                                   petType: petType,
                                   emirate: emirate,
                                   area: area,
                                   lastSeenDate: lastSeenDate,
                                   petDescription: petDescription,
                                   contactInfo: contactInfo,
                                   reportDate: Date(),
                                   isFound: isFound
                               )

                               modelContext.insert(report)

                               showSavedAlert = true
                           }
        }
        .bold()
        .foregroundColor(cardColor)
        .frame(maxWidth: .infinity)
        .padding()
        .background(primaryGreen)
        .cornerRadius(30)
        .padding(.horizontal)
        .padding(.bottom, 12)
    }
        .background(background.ignoresSafeArea())
                .environment(\.colorScheme, .light)
                .alert("Missing Information",
                               isPresented: $showMissingAlert) {

                            Button("OK", role: .cancel) { }

                        } message: {

                            Text("Please fill in all fields.")
                        }

                        .alert("Report Submitted",
                               isPresented: $showSavedAlert) {

                            Button("OK") {
                                dismiss()
                            }

                        } message: {

                            Text("Your report has been submitted successfully.")
                        }
                    }
                }

                #Preview {
                    AddLostPetView()
                        .modelContainer(for: LostPet.self, inMemory: true)
                }
}
