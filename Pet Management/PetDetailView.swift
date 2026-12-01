//
//  PetDetailView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 01/12/2026.
//

import SwiftUI
import SwiftData

struct PetDetailView: View {

    let pet: Pet

    var body: some View {

        Text(pet.petName)
    }
}
