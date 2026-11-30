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
                .background(Color(.white))
                .cornerRadius(18)
                    .overlay(RoundedRectangle(cornerRadius: 18)
                        .stroke(Color("PrimaryColor"), lineWidth: 1))
            }
            .listRowBackground(cardColor)
            
            TextField("Emirate", text: $emirate)
            TextField("Area", text: $area)
            DatePicker("Last Seen Date", selection: $lastSeenDate)
            TextField("Pet Description", text: $petDescription)
        }
    }
}
