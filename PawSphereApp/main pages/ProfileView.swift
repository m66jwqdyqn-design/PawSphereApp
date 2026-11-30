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

    @Query private var users: [User]
    var body: some View {
     List {
         Section{}
         Section{}
         Section{}
         Section{}
        }
    }
}

#Preview {
    ProfileView()
}
