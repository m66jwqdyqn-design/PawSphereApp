//
//  LostAndFoundView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 29/11/2026.
//

import SwiftUI
import SwiftData

struct LostAndFoundView: View {

    var body: some View {
        NavigationStack {
            ZStack {
                Color("backgroundColor")
                    .ignoresSafeArea()

                VStack {
                    Text("Lost & Found")
                }
            }
            .navigationTitle("Lost & Found")
        }
    }
}

#Preview {
    LostAndFoundView()
}
