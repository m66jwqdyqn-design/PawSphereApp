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
                        id: UUID(),
                        serviceName: "Full Grooming",
                        serviceCategory: "Grooming",
                        serviceDescription: "Bath, haircut and brushing",
                        servicePrice: 120,
                        serviceDuration: 60,
                        serviceIncludes: "Bath, haircut and brushing"
                    )

                    let service2 = Service(
                        id: UUID(),
                        serviceName: "Bath & Dry",
                        serviceCategory: "Grooming",
                        serviceDescription: "Pet shampoo and blow dry",
                        servicePrice: 70,
                        serviceDuration: 30,
                        serviceIncludes: "Shampoo and drying"
                    )

                    let service3 = Service(
                        id: UUID(),
                        serviceName: "Nail Trimming",
                        serviceCategory: "Pet Care",
                        serviceDescription: "Safe nail trimming",
                        servicePrice: 35,
                        serviceDuration: 15,
                        serviceIncludes: "Nail cutting and filing"
                    )

                    let service4 = Service(
                        id: UUID(),
                        serviceName: "Ear Cleaning",
                        serviceCategory: "Pet Care",
                        serviceDescription: "Gentle ear cleaning",
                        servicePrice: 40,
                        serviceDuration: 15,
                        serviceIncludes: "External ear cleaning"
                    )

                    let service5 = Service(
                        id: UUID(),
                        serviceName: "Teeth Cleaning",
                        serviceCategory: "Pet Care",
                        serviceDescription: "Dental care and cleaning",
                        servicePrice: 50,
                        serviceDuration: 20,
                        serviceIncludes: "Teeth brushing"
                    )

                    modelContext.insert(service1)
                    modelContext.insert(service2)
                    modelContext.insert(service3)
                    modelContext.insert(service4)
                    modelContext.insert(service5)
                }
            }
        }
