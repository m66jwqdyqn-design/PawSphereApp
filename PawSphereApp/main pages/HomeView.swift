//
//  HomeView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 29/11/2026.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @AppStorage("isDarkMode")private var isDarkMode = false
    @AppStorage("loggedInEmail") private var loggedInEmail = ""
    @Query private var users: [User]
    @Query private var pets: [Pet]
    @Query(sort: \Booking.bookingDate) private var bookings: [Booking]
    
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
    var body: some View {
        NavigationStack {
            ZStack {
                background
                    .ignoresSafeArea()
                ScrollView {
                    VStack (alignment: .leading, spacing: 20){
                        HStack{
                            Text("PawSphere")
                                .foregroundColor(primaryGreen)
                                .font(.system(.largeTitle, design: .serif))
                                .bold()
                            //nav
                            Spacer()
                            Image(systemName: "bell")
                                .font(.system(size: 24))
                                .foregroundStyle(primaryGreen)
                        }
                        VStack(alignment: .leading,spacing: 5) {
                            if let user = users.first(where: {
                                $0.email.lowercased() == loggedInEmail
                            }) {

                                Text("Hello, \(user.username)")
                                    .foregroundColor(primaryGreen)
                                    .font(.system(.largeTitle, design: .serif))
                                    .bold()
                            }
                            Text("A little care for every paw ")
                                .font(.system(size: 15))
                                .foregroundColor(.gray)
                            
                        }
                        HStack{
                            Text("Your Pets")
                                .foregroundColor(primaryGreen)
                                .font(.system(size: 20))
                                .bold()
                            
                            Spacer()
                            NavigationLink(destination: MyPetsView()){
                                Text("View all")
                                    .font(.system(size: 14))
                                    .foregroundColor(primaryGreen)
                            }
                        }
                        if pets.isEmpty {
                            Text("You have no pets yet")
                                .font(.system(size: 14))
                                .foregroundColor(.gray)
                        } else {
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 10) {
                                    ForEach(pets) { pet in
                                        
                                        HStack(spacing: 10){
                                            Image(systemName: "pawprint")
                                                .font(.system(size: 22))
                                                .foregroundColor(primaryGreen)
                                                .frame(width: 44, height: 44)
                                                .background(lightGreen)
                                                .clipShape(Circle())
                                            VStack(alignment: .leading ,spacing: 4){
                                                Text(pet.petName)
                                                    .font(.system(.headline, design: .serif))
                                                    .bold()
                                                    .foregroundColor(primaryGreen)
                                                Text("\(pet.petType) · \(pet.petAge) years")
                                                    .font(.system(size: 14))
                                                    .foregroundColor(.gray)
                                                
                                            }
                                            Spacer()
                                            Image(systemName: "chevron.right")
                                                .font(.system(size: 14))
                                                .foregroundColor(.gray)
                                            
                                        }
                                        .padding(12)
                                        .background(cardColor)
                                        .cornerRadius(15)
                                    }
                                }
                            }
                        }
                        
                        Text("Explore PawSphere")
                            .font(.system(size: 20))
                            .bold()
                            .foregroundStyle(primaryGreen)
                        
                        
                        VStack(spacing: 10){
                            HStack(spacing: 10){
                                NavigationLink(destination: MyPetsView()){
                                    VStack(alignment: .leading, spacing: 12){
                                        Image(systemName: "pawprint")
                                            .font(.system(size: 24))
                                        Text("My Pets")
                                            .bold()
                                    }
                                    .foregroundColor(primaryGreen)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding()
                                    .background(lightGreen)
                                    .cornerRadius(15)
                                }
                                
                                NavigationLink(destination: PetCareView()){
                                    VStack(alignment: .leading, spacing: 12){
                                        Image(systemName: "heart")
                                            .font(.system(size: 24))
                                        Text("Pet Care")
                                            .bold()
                                    }
                                    .foregroundColor(primaryGreen)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding()
                                    .background(peach)
                                    .cornerRadius(15)
                                }
                            }
                            HStack(spacing: 10){
                                NavigationLink(destination: ServicesView()){
                                    
                                    VStack(alignment:.leading, spacing: 15 ){
                                        Image(systemName: "scissors")
                                            .font(.system(size: 24))
                                        Text("Store services")
                                            .bold()
                                    }
                                    .foregroundColor(primaryGreen)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding()
                                    .background(peach)
                                    .cornerRadius(15)
                                }
                                
                                NavigationLink(destination:ProductsView()){
                                    VStack(alignment:.leading, spacing: 15 ){
                                        Image(systemName: "cart")
                                            .font(.system(size: 24))
                                        Text("Products")
                                            .bold()
                                    }
                                    .foregroundColor(primaryGreen)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding()
                                    .background(lightGreen)
                                    .cornerRadius(15)
                                    
                                }
                            }
                        }
                        
                        HStack {
                            
                            Text("Next booking")
                                .font(.system(size: 20))
                                .bold()
                                .foregroundColor(primaryGreen)
                            
                            Spacer()
                            
                            NavigationLink(destination: BookingsView()) {
                                
                                Text("View all")
                                    .font(.system(size: 14))
                                    .foregroundColor(primaryGreen)
                            }
                        }
                        if let booking = bookings.first(where: {
                            $0.bookingDate >= Date()
                        }){
                            NavigationLink(destination: EditBookingView(booking: booking)) {
                                HStack(spacing: 15){
                                    Image(systemName: "calendar")
                                        .font(Font.system(size: 24))
                                        .foregroundStyle(primaryGreen)
                                    VStack(alignment: .leading ,spacing: 8){
                                        Text("\(booking.pet.petName) · \(booking.service.serviceName)")
                                            .font(.system(size: 16))
                                            .bold()
                                            .foregroundColor(primaryGreen)
                                        Text(booking.bookingDate.formatted(
                                            date: .abbreviated,
                                            time: .shortened
                                        ) )
                                        .font(.system(size: 13))
                                        .foregroundColor(.gray)
                                    }
                                    Spacer()
                                }
                                .padding()
                                        .frame(height: 100)
                                        .background(cardColor)
                                        .cornerRadius(16)
                                
                            }
                        }else {
                            HStack(spacing: 15){
                                Image(systemName: "calendar")
                                    .font(Font.system(size: 24))
                                    .foregroundStyle(primaryGreen)
                                VStack(alignment: .leading ,spacing: 8){
                                    Text("No upcoming bookings")
                                        .font(.system(size: 16))
                                        .bold()
                                        .foregroundStyle(primaryGreen)
                                    Text("Book a service for your pet")
                                        .font(.system(size: 13))
                                        .foregroundColor(.gray)
                                }
                                Spacer()
                            }
                            .padding()
                                    .frame(height: 100)
                                    .background(cardColor)
                                    .cornerRadius(16)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 15)
                    }
                }
            }
        .navigationBarHidden(true)
        }
    
    }


#Preview {
    HomeView()
}
