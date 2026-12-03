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

    @AppStorage("isDarkMode") private var isDarkMode = false
    @AppStorage("loggedInEmail") private var loggedInEmail = ""

    @Query private var pets: [Pet]
    @Query private var bookings: [Booking]
    @State private var showAlert = false

    @State private var selctedType = "All"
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

    var myPets: [Pet] {
        var result: [Pet] = []
        for pet in pets{
            if pet.user.email.lowercased() == loggedInEmail{
                if selctedType == "All" || pet.petType == selctedType{
                    result.append(pet)
                }
            }
                
            }
        return result
        }

    var body: some View {
        ZStack{
            background
                .ignoresSafeArea()
            VStack(alignment: .leading){
                Text("My Pets")
                    .foregroundStyle(primaryGreen)
                    .font(.system(.largeTitle, design: .serif))
                    .bold()
                    .padding(.horizontal, 20)
            List {
                Picker("Pet Type", selection: $selctedType) {
                    Text("All").tag("All")
                    Text("Cat").tag("Cat")
                    Text("Dog").tag("Dog")
                    Text("Bird").tag("Bird")
                    Text("Other").tag("Other")
                }
                .pickerStyle(.segmented)
                .listRowBackground(background)
                
                if myPets.isEmpty {
                    
                    Text("No pets found in this category")
                        .foregroundColor(.secondary)
                        .listRowBackground(cardColor)
                    
                } else {
                    
                    ForEach(myPets) { pet in
                        
                        NavigationLink(destination: PetDetailView(pet: pet)) {
                            
                            HStack(spacing: 15) {
                                
                                if pet.petType == "Cat" {
                                    Image(systemName: "cat.fill")
                                        .font(.system(size: 30))
                                        .foregroundColor(primaryGreen)
                                        
                                }else if pet.petType == "Dog" {
                                    Image(systemName: "dog.fill")
                                        .font(.system(size: 30))
                                        .foregroundColor(primaryGreen)
                                        
                                } else if pet.petType == "Bird" {
                                    Image(systemName: "bird.fill")
                                        .font(.system(size: 30))
                                        .foregroundColor(primaryGreen)
                                        
                                }else {
                                    Image(systemName: "pawprint.fill")
                                        .font(.system(size: 30))
                                        .foregroundColor(primaryGreen)
                                        
                                }
                                
                                VStack(alignment: .leading, spacing: 5) {
                                    
                                    Text(pet.petName)
                                        .font(.headline)
                                        .foregroundColor(primaryGreen)
                                    
                                    Text(pet.petType)
                                        .foregroundColor(.gray)
                                    
                                    Text(pet.petBreed)
                                        .foregroundColor(.gray)
                                    
                                    Text(pet.petAge)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                            .padding(.vertical, 10)
                        }
                        .listRowBackground(cardColor)
                    }
                    .onDelete { indexSet in
                        
                        let currentPets = myPets
                        
                        for index in indexSet {
                            let pet = currentPets[index]
                            
                            var hasBooking = false
                            for booking in bookings {
                                if booking.pet.id == pet.id {
                                    hasBooking = true
                                }
                            }
                            
                            if hasBooking {
                                showAlert = true
                            }else {
                                modelContext.delete(pet)
                            }
                        }
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(background)
        }
    }
        .tint(primaryGreen)
        .alert("cannot delete pet", isPresented: $showAlert){
            Button("OK" , role: .cancel){}
        }message: {
            Text("this pet has a booking")
        }
        .toolbar {

            ToolbarItem(placement: .navigationBarTrailing) {

                NavigationLink(destination: AddPetView()) {
                    HStack(spacing: 5){
                        Image(systemName: "pawprint.fill")
                        Image(systemName: "plus")
                            .foregroundColor(primaryGreen)
                    }
                }
            }
        }
    }
}

#Preview {
    MyPetsView()
}
