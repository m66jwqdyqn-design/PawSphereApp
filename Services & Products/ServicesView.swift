//
//  ServicesView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 29/11/2026.
//

import SwiftUI
import SwiftData

struct ServicesView: View {
    @Environment(\.modelContext) private var modelContext

    @Query private var services: [Service]
    
    var body: some View {
        List(services) { service in
            NavigationLink(destination: BookingView(service: service)) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(service.serviceName)
                        .bold()
                        .foregroundColor(Color("PrimaryColor"))
                    
                    Text(service.serviceDescription)
                        .foregroundColor(.gray)
                    
                    Text("AED \(service.servicePrice, specifier: "%.2f")")
                        .foregroundColor(Color("PrimaryColor"))
                }
            }
        }
        
        .navigationTitle("Store Services")
        .scrollContentBackground(.hidden)
        .background(Color("backgroundColor"))
        .onAppear {
                    addServices()
                }
            }

            func addServices() {

                if services.isEmpty {

                    let service1 = Service(
                        serviceName: "Full Grooming",
                        serviceDescription: "Bath, haircut and brushing",
                        servicePrice: 120
                    )

                    let service2 = Service(
                        serviceName: "Bath & Dry",
                        serviceDescription: "Pet shampoo and blow dry",
                        servicePrice: 70
                    )

                    let service3 = Service(
                        serviceName: "Nail Trimming",
                        serviceDescription: "Safe nail trimming",
                        servicePrice: 35
                    )

                    let service4 = Service(
                        serviceName: "Ear Cleaning",
                        serviceDescription: "Gentle ear cleaning",
                        servicePrice: 40
                    )

                    let service5 = Service(
                        serviceName: "Teeth Cleaning",
                        serviceDescription: "Dental care and cleaning",
                        servicePrice: 50
                    )

                    modelContext.insert(service1)
                    modelContext.insert(service2)
                    modelContext.insert(service3)
                    modelContext.insert(service4)
                    modelContext.insert(service5)
                }
            }
        }
