//
//  SettingsView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 01/12/2026.
//

import SwiftUI
import UserNotifications

struct SettingsView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false

    @AppStorage("notificationsEnabled") private var notificationsEnabled = false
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
        VStack{
            Text("Settings")
                .foregroundColor(primaryGreen)
                .font(.system(.largeTitle, design: .rounded))
                .bold()
                .padding(.horizontal, 20)
        
        Form {
            
            Section("Appearance") {
                Toggle("Enable Dark Mode", isOn: $isDarkMode)
                
            }
            .listRowBackground(cardColor)
            
            Section("Notifications") {
                Toggle("Enable Notifications", isOn: $notificationsEnabled)
                    .onChange(of: notificationsEnabled){
                        if notificationsEnabled {
                            requestNotificationPermission()
                        }
                    }
            }
            .listRowBackground(cardColor)
            
        }
        .scrollContentBackground(.hidden)
    }
        
        .tint(primaryGreen)
        .background(background.ignoresSafeArea())
    }
    
        
    func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(
            options: [.alert, .badge, .sound]) { granted, error in
                if granted{
                    print("permission granted")
                }else{
                    print("permission denied")
                }
            }
    }
}

#Preview {
    SettingsView()
}
