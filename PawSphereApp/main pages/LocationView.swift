//
//  LocationView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 29/11/2026.
//

import SwiftUI
import MapKit

struct LocationView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @State private var searchText = ""
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(
                latitude: 25.1124,
                longitude: 55.1990
            ),
            span: MKCoordinateSpan(
                latitudeDelta: 0.05,
                longitudeDelta: 0.05
            )
        )
    )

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
        Map(position: $cameraPosition) {
            Marker(
                "Cinema 1",
                systemImage: "film.fill",
                coordinate: CLLocationCoordinate2D(
                    latitude: 25.2048,
                    longitude: 55.2708
                )
            )
            .tint(Color("PrimaryColor"))
            Marker(
                           "Cinema 2",
                           systemImage: "film.fill",
                           coordinate: CLLocationCoordinate2D(
                               latitude: 25.1972,
                               longitude: 55.2796
                           )
                       )
            .tint(Color("SecondaryColor"))
        }
        .navigationTitle("Cinema Map")
    }
}
