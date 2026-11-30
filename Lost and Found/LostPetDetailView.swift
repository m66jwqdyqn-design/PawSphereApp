//
//  LostPetDetailView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 30/11/2026.
//

import SwiftUI
import SwiftData

struct LostPetDetailView: View {

    var pet: LostPet

    var body: some View {
        Text(pet.petName)
    }
}
