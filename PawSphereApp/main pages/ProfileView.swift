//
//  ProfileView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 29/11/2026.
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
     List {
         Section("Profile"){
             HStack{
                 Image(systemName: "person.circle")
                 if let user = users.first(where: { $0.email == loggedInEmail }) {
                     Text(user.username)
                 }
             }
             .foregroundStyle(primaryGreen)
         }
         Section{}
         Section{}
         Section{}
        }
    }
}

#Preview {
    ProfileView()
}
