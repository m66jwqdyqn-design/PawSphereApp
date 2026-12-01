//
//  ServicesView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 29/11/2026.
//

import SwiftUI
import SwiftData

struct ServicesView: View {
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
    }

}

#Preview {
    ServicesView()
}
