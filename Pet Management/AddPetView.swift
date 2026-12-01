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
    
    @Query private var users :[User]
    @State private var petName = ""
    @State private var petType = "Cat"
    @State private var gender = "Female"
    @State private var petBreed = ""
    @State private var petAge = "1-3 months"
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

    var cardColor: Color {
        isDarkMode
        ? Color(red: 0.82, green: 0.78, blue: 0.73)
        : .white
    }
    var breeds: [String] {
        if petType == "Cat" {
            return [
                "Persian",
                "British Shorthair",
                "Scottish Fold",
                "Siamese",
                "Maine Coon",
                "Ragdoll",
                "Bengal",
                "Sphynx",
                "Russian Blue",
                "Other"
            ]
        }else if petType == "Dog" {
            return[
                "Golden Retriever",
                "Labrador",
                "German Shepherd",
                "Pomeranian",
                "Husky",
                "Poodle",
                "Shih Tzu",
                "Chihuahua",
                "French Bulldog",
                "Other"
            ]
        }else if petType == "Bird" {
            return [
                "Budgerigar",
                "Cockatiel",
                "Lovebird",
                "African Grey",
                "Canary",
                "Macaw",
                "Cockatoo",
                "Finch",
                "Conure",
                "Other"
            ]
        }else{
            return[
                "Rabbit",
                "Hamster",
                "Turtle",
                "Other"
            ]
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
                Picker("Breed", selection: $petBreed){
                    Text("Select Breed").tag("")
                    
                    ForEach(breeds, id: \.self){breed in
                        Text(breed).tag(breed)
                    }
                }
            }
            .listRowBackground(cardColor)

            Section("Age and Weight") {
                Picker("Age", selection: $petAge){
                    Text("1-3 months").tag("1-3 months")
                    Text("4-6 months").tag("4-6 months")
                    Text("7-12 months").tag("7-12 months")
                    Text("1-2 years").tag("1-2 years")
                    Text("3-5 years").tag("3-5 years")
                    Text("6-9 years").tag("6-9 years")
                    Text("10+ years").tag("10+ years")
                }
                TextField("Weight (kg)", value: $petWeight, format: .number)
                    .keyboardType(.decimalPad)
            }
            .listRowBackground(cardColor)

            Section("Description") {
                TextField("Description", text: $petDescription, axis: .vertical)
                
            }
            .listRowBackground(cardColor)

            Button("Save Pet") {
                savePet()
            }
            .foregroundColor(primaryGreen)
            .listRowBackground(cardColor)
            
            if !message.isEmpty {
                Text(message)
                    .foregroundColor(.red)
                    .listRowBackground(cardColor)
            }
        }
        .navigationTitle("Add Pet")
        .tint(primaryGreen)
        .scrollContentBackground(.hidden)
        .background(background)
    }
    func savePet() {
        if petName.isEmpty || petBreed.isEmpty || petAge.isEmpty || petWeight <= 0 {
            message = "Please fill in all the fields"
            
        }
        else if let user = users.first(where:{
            $0.email.lowercased() == loggedInEmail
        }){
            let newPet = Pet(
                id: UUID(),
                user: user,
                petName: petName,
                petType: petType,
                gender: gender,
                petBreed: petBreed,
                petAge: petAge,
                petWeight: petWeight,
                petDescription: petDescription
            )
            modelContext.insert(newPet)
            dismiss()
        }else {
            message = "User not found"
        }
    }
}

#Preview {
    AddPetView()
}
