//
//  SettingsView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 01/12/2026.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false

    @AppStorage("notificationsEnabled") private var notificationsEnabled = false


    var body: some View {

        Form {

            Section("Appearance") {

            }

            Section("Notifications") {

            }

            Section("General") {

            }
        }
        .navigationTitle("Settings")
    }
}

#Preview {
    SettingsView()
}
