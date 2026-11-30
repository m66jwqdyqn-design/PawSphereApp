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
    @State private var branch = "Dubai"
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
    
        let dubai = CLLocationCoordinate2D(
            latitude: 25.1124,
            longitude: 55.1990
        )

        let sharjah = CLLocationCoordinate2D(
            latitude: 25.3290,
            longitude: 55.3890
        )

    var body: some View {
        ZStack{
            background
                .ignoresSafeArea()
            ScrollView{
                VStack(alignment: .leading, spacing: 20){
                    Text("Store Locations")
                        .font(.system(.largeTitle, design: .serif))
                        .bold()
                        .foregroundStyle(primaryGreen)
                    
                    Picker("Branch", selection: $branch){
                        Text("Dubai").tag("Dubai")
                        Text("Sharjah").tag("Sharjah")
                    }
                    .pickerStyle(.segmented)
                    
                Map(position: $cameraPosition) {
                    Marker(
                        "PawSphere Dubai",
                        systemImage: "pawprint.fill",
                        coordinate: dubai
                    )
                    .tint(primaryGreen)
                    Marker(
                        "PawSphere Sharjah",
                        systemImage: "pawprint.fill",
                        coordinate: sharjah
                    )
                    .tint(primaryGreen)
                }
                .frame(height: 280)
                .cornerRadius(20)
                .onChange(of: branch) {
                    cameraPosition = .region(
                                                MKCoordinateRegion(
                                                    center: branch == "Dubai"
                                                    ? dubai : sharjah,

                                                    span: MKCoordinateSpan(
                                                        latitudeDelta: 0.05,
                                                        longitudeDelta: 0.05
                                                    )
                                                )
                                            )
                        
                    }
                    VStack(alignment: .leading, spacing: 10){
                        Text("PawSphere - \(branch)")
                            .font(.system(.title, design: .serif))
                            .bold()
                            .foregroundStyle(primaryGreen)
                        Text(branch == "Dubai"
                        ? "Al Barsha, Dubai"
                             : "Al Majaz, Sharjah")
                        .foregroundColor(.gray)
                        
                        Text("Daily - 9:00am - 6:00pm")
                            .foregroundColor(primaryGreen)
                        
                        Text("Weekly - 9:00am - 6:00pm")
                            .foregroundColor(primaryGreen)
                        Text(branch == "Dubai"
                             ? "Phone : +971 4 837 4119"
                             : "Phone : +971 6 282 1119")
                        .font(.system(size: 13))
                        .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(cardColor)
                    .cornerRadius(20)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 15)
            }
        }
    }
    }

