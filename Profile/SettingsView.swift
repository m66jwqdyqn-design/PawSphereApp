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


    var body: some View {

        Form {

            Section("Appearance") {
                Toggle("Enable Dark Mode", isOn: $isDarkMode)

            }

            Section("Notifications") {
                Toggle("Enable Notifications", isOn: $notificationsEnabled)
                    .onChange(of: notificationsEnabled){
                        if notificationsEnabled {
                            requestNotificationPermission()
                        }
                    }
            }

        }
        
        .navigationTitle("Settings")
        .tint(Color("PrimaryColor"))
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
