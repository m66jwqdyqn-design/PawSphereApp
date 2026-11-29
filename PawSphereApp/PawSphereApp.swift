//
//  PawSphereAppApp.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 15/10/2026.
//

import SwiftUI
import SwiftData
@main
struct PawSphereApp: App {
    var body: some Scene {
        WindowGroup {
            OnboardingView()
        }
        .modelContainer(for: [
            User.self,
            Pet.self,
            HealthRecord.self,
            Nutrition.self,
            CareReminder.self,
            Service.self,
            Product.self,
            Booking.self,
            LostPet.self,
            FoundPet.self
        ])
    }
}
