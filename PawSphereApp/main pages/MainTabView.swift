//
//  MainTabView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 12/11/2026.
//


import SwiftUI

struct MainTabView: View {
    

    var body: some View {

        TabView {
            NavigationStack{
                HomeView()
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }
            NavigationStack{
                LocationView()
            }
            .tabItem {
                Image(systemName: "map.fill")
                Text("Location")
            }
            //LostAndFound
            NavigationStack{
                LostAndFoundView()
            }
            .tabItem {
                Image(systemName: "pawprint.fill")
                Text("Lost & Found")
            }
            //Bookings
            NavigationStack{
                BookingsView()
            }
            .tabItem {
                Image(systemName: "calendar")
                Text("Bookings")
            }
            //profile
            NavigationStack{
                ProfileView()
            }
            .tabItem {
                Image(systemName: "person.crop.circle")
                Text("Profile")
            }
        }
        .tint(Color("PrimaryColor"))

    }
}

#Preview {
    MainTabView()
}
