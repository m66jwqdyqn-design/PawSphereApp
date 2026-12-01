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
    
    @Query private var users:[User]
    @State private var petName = ""
    @State private var petType = "Cat"
    @State private var gender = "Female"
    @State private var petBreed = ""
    @State private var petAge = 0
    @State private var petWeight = 0.0
    @State private var petDescription: String = ""
    @State private var message: String = ""


    var body: some View {

        Form {

            Section("Pet Information") {
                
            }

            Section("Age and Weight") {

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
