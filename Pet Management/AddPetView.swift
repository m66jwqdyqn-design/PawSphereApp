//
//  AddPetView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 01/12/2026.
//

import SwiftUI
import SwiftData

struct AddPetView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @AppStorage("isDarkMode") private var isDarkMode = false
    @AppStorage("loggedInEmail") private var loggedInEmail = ""
    
    @Query private var pets :[Pet]
    @State private var petName = ""
    @State private var petType = "Cat"
    @State private var gender = "Female"
    @State private var petBreed = ""
    @State private var petAge = 0
    @State private var petWeight = 0.0
    @State private var petDescription: String = ""
    @State private var message: String = ""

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
    var lightGreen: Color {
        isDarkMode
        ? Color(red: 0.64, green: 0.68, blue: 0.59)
        : Color(red: 0.87, green: 0.88, blue: 0.82)
    }

    var peach: Color {
        isDarkMode
        ? Color(red: 0.74, green: 0.58, blue: 0.48)
        : Color(red: 0.92, green: 0.81, blue: 0.73)
    }

    var cardColor: Color {
        isDarkMode
        ? Color(red: 0.82, green: 0.78, blue: 0.73)
        : .white
    }
    
    var myPets: [Pet] {
        pets.filter{
            $0.user.email.lowercased() == loggedInEmail
        }
    }
    var body: some View {

        Form {

            Section("Pet Information") {
                
                TextField("Name", text: $petName)
                Picker("Type", selection: $petType) {
                    Text("Cat").tag("Cat")
                    Text("Dog").tag("Dog")
                    Text("Bird").tag("Bird")
                    Text("Other").tag("Other")
                    
                }
                Picker("Gender", selection: $gender) {
                    Text("Female").tag("Female")
                    Text("Male").tag("Male")
                }
                TextField("Breed", text: $petBreed)
            }
            .listRowBackground(cardColor)

            Section("Age and Weight") {
                TextField("Age", value: $petAge, format: .number)
                    .keyboardType(.numberPad)
            }

            Section("Description") {

            }

            Button("Save Pet") {

            }
        }
        .navigationTitle("Add Pet")
    }
}

#Preview {
    AddPetView()
}
