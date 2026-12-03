//
//  ProfileView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad
//

import SwiftUI
import SwiftData

struct ProfileView: View {
    @AppStorage("loggedInEmail") private var loggedInEmail = ""
    @AppStorage("isLoggedIn") private var isLoggedIn = false
    @AppStorage("isDarkMode") private var isDarkMode = false

    @Query private var users: [User]
    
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
        ZStack{
            background
                .ignoresSafeArea()
            VStack(alignment: .leading){
            Text("Profile")
                .foregroundColor(primaryGreen)
                .font(.system(.largeTitle, design: .serif))
                .bold()
                .padding(.leading, 20)
                
            List {
                Section(""){
                    HStack{
                        Image(systemName: "person.circle")
                            .font(.system(size: 50))
                        VStack(alignment: .leading, spacing: 5){
                            ForEach(users){ user in
                                if user.email.lowercased() == loggedInEmail{
                                    Text(user.username)
                                    Text(loggedInEmail)
                                        .foregroundColor(.secondary)
                                }
                                
                            }
                        }
                    }
                    .foregroundStyle(primaryGreen)
                }
                
                Section("Manage Pets"){
                    NavigationLink(destination: MyPetsView()) {
                        HStack{
                            Image(systemName: "pawprint.fill")
                            Text("My Pets")
                        }
                        
                    }
                    .foregroundStyle(primaryGreen)
                }
                NavigationLink(destination: SettingsView()) {
                    HStack{
                        Image(systemName: "gearshape")
                        Text("Settings")
                    }
                    .foregroundColor(primaryGreen)
                }
                Section{
                    Button("Logout") {
                        isLoggedIn = false
                        loggedInEmail = ""
                    }
                    .foregroundColor(.red)
                }
                Section{
                    Text("PawSphere helps pet owners manage their pets, and find lost pets.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .scrollContentBackground(.hidden)
    
        }
    }
        .tint(primaryGreen)
    }
}

#Preview {
    ProfileView()
}
