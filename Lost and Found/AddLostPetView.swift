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
    @State private var petType: String = "Cat"
    @State private var emirate: String = "Dubai"
    @State private var area: String = ""
    @State private var lastSeenDate: Date = Date()
    @State private var petDescription: String = ""
    @State private var contactInfo: String = ""
    @State private var isFound: Bool = false

    @State private var showMissingAlert: Bool = false
    @State private var showSavedAlert: Bool = false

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

        ScrollView {

            VStack(alignment: .leading, spacing: 15) {

                Text("Add Lost Pet")
                    .font(.system(.largeTitle, design: .serif))
                    .bold()
                    .foregroundColor(primaryGreen)

                Text("Pet Information")
                    .font(.headline)
                    .foregroundColor(primaryGreen)

                TextField("Pet Name", text: $petName)
                    .padding()
                    .background(cardColor)
                    .cornerRadius(18)
                    .overlay(
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(primaryGreen, lineWidth: 1)
                    )

                Picker("Pet Type", selection: $petType) {

                    Label("Cat", systemImage: "cat.fill")
                        .tag("Cat")

                    Label("Dog", systemImage: "dog.fill")
                        .tag("Dog")

                    Label("Bird", systemImage: "bird.fill")
                        .tag("Bird")

                    Label("Other", systemImage: "pawprint.fill")
                        .tag("Other")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(cardColor)
                .cornerRadius(18)
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(primaryGreen, lineWidth: 1)
                )
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(cardColor)
                .cornerRadius(18)
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(primaryGreen, lineWidth: 1)
                )

                Text("Last Seen Information")
                    .font(.headline)
                    .foregroundColor(primaryGreen)

                Picker("Emirate", selection: $emirate) {

                    Text("Dubai").tag("Dubai")
                    Text("Abu Dhabi").tag("Abu Dhabi")
                    Text("Ajman").tag("Ajman")
                    Text("Sharjah").tag("Sharjah")
                    Text("Ras Al Khaimah").tag("Ras Al Khaimah")
                    Text("Fujairah").tag("Fujairah")
                    Text("Umm Al Quwain").tag("Umm Al Quwain")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(cardColor)
                .cornerRadius(18)
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(primaryGreen, lineWidth: 1)
                )

                TextField("Area", text: $area)
                    .padding()
                    .background(cardColor)
                    .cornerRadius(18)
                    .overlay(
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(primaryGreen, lineWidth: 1)
                    )

                DatePicker(
                    "Last Seen Date",
                    selection: $lastSeenDate,
                    in: ...Date(),
                    displayedComponents: .date
                )
                .padding()
                .background(cardColor)
                .cornerRadius(18)
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(primaryGreen, lineWidth: 1)
                )

                TextField(
                    "Pet Description",
                    text: $petDescription,
                    axis: .vertical
                )
                .frame(minHeight: 80, alignment: .topLeading)
                .padding()
                .background(cardColor)
                .cornerRadius(18)
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(primaryGreen, lineWidth: 1)
                )

                Text("Contact Information")
                    .font(.headline)
                    .foregroundColor(primaryGreen)

                TextField("Contact Number", text: $contactInfo)
                    .keyboardType(.phonePad)
                    .padding()
                    .background(cardColor)
                    .cornerRadius(18)
                    .overlay(
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(primaryGreen, lineWidth: 1)
                    )

                Text("Pet Status")
                    .font(.headline)
                    .foregroundColor(primaryGreen)

                Toggle(
                    isFound ? "Found" : "Not Found",
                    isOn: $isFound
                )
                .tint(primaryGreen)
                .padding()
                .background(cardColor)
                .cornerRadius(18)
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(primaryGreen, lineWidth: 1)
                )

                Button("Submit Report") {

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
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(primaryGreen)
                .cornerRadius(30)
                .padding(.top, 10)
            }
            .padding(20)
            .foregroundStyle(primaryGreen)
            .tint(primaryGreen)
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
