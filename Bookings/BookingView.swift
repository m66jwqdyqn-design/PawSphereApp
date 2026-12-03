//
//  BookingView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad 
//

import SwiftUI
import SwiftData
import UserNotifications

struct BookingView: View {
    @Environment(\.modelContext) private var modelContext
        @Environment(\.dismiss) private var dismiss
        @AppStorage("isDarkMode") private var isDarkMode = false
        @AppStorage("loggedInEmail") private var loggedInEmail = ""
        @AppStorage("notificationsEnabled") private var notificationsEnabled = false

        @Query private var pets: [Pet]

        @State private var selectedPet: Pet?
        @State private var date = Date()
        @State private var notes = ""
        @State private var showError = false
        @State private var success = false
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
        var result: [Pet] = []
        for pet in pets{
            if pet.user.email.lowercased() == loggedInEmail{
                    result.append(pet)
                }
            }
        return result
        }
    let service: Service
    var body: some View {

        Form {

            Section("Service") {
                HStack{
                    Text(service.serviceName)
                    Spacer()
                    Text("AED \(service.servicePrice, specifier: "%.2f")")
                    .foregroundColor(.secondary)
                }
            }

            Section("Pet") {
                Picker("Select a pet", selection: $selectedPet) {
                    Text("Select Pet")
                        .tag(nil as Pet?)
                    ForEach(myPets){pet in
                        if pet.petType == "Cat"{
                            Label(pet.petName, systemImage: "cat.fill")
                                .tag(pet as Pet?)
                        }else if pet.petType == "Dog"{
                            Label(pet.petName, systemImage: "dog.fill")
                                .tag(pet as Pet?)
                        }else if pet.petType == "Bird"{
                            Label(pet.petName, systemImage: "bird.fill")
                                .tag(pet as Pet?)
                        }else{
                            Label(pet.petName, systemImage: "pawprint.fill")
                                .tag(pet as Pet?)
                        }
                                        }
                }
            }

            Section("Date and Time") {
                DatePicker("Appointment", selection: $date, in: Date()..., displayedComponents: [.date, .hourAndMinute])
            }

            Section("Notes") {
                TextField("Notes", text: $notes)
            }
            Button("Save Booking"){
                saveBooking()
            }
        }
        .navigationTitle("Book Service")
        .tint(Color("PrimaryColor"))
                .scrollContentBackground(.hidden)
                .background(Color("backgroundColor"))
                .alert("Booking Saved", isPresented: $success) {

                    Button("Done") {
                        dismiss()
                    }
                }
                .alert("Please select a pet or check storage", isPresented: $showError){
                    Button("Ok"){}
                }
    }
    func saveBooking() {

            if let pet = selectedPet {

                let newBooking = Booking(
                    id: UUID(),
                    pet: pet,
                    service: service,
                    bookingDate: date,
                    bookingStatus: "Pending",
                    bookingNotes: notes
                )

                modelContext.insert(newBooking)

                do {

                    try modelContext.save()
                    if notificationsEnabled {
                        let content = UNMutableNotificationContent()
                        content.title = "Booking Reminder"
                        content.body = "Dont forget your pet appointment"
                        content.sound = .default
                        
                        let reminderDate = date.addingTimeInterval(-3600)
                        let dateComponents = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute], from: reminderDate)
                        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: false)
                        
                        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
                        UNUserNotificationCenter.current().add(request)
                        
                    }
                        
                    success = true

                } catch {

                    modelContext.rollback()
                    showError = true
                }

            } else {

                showError = true
            }
        }
}
