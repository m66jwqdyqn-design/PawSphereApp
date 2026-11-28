//
//  R registerTapView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 09/11/2026.
//


import SwiftUI

struct RegisterTabView: View {
    @State var selectedTab: Int = 0
    let green = Color(red: 0.10, green: 0.35, blue: 0.27)

    var body: some View {

        VStack(spacing: 0){
            HStack(spacing: 0)
            {
                Button
                {
                    selectedTab = 0
                }label: {
                    VStack(spacing: 10) {
                        Text("Sign Up")
                            .font(.headline)
                            .foregroundColor(selectedTab == 0 ? green : .gray)
                        Rectangle()
                            .fill(selectedTab == 0 ? green : .clear)
                            .frame(height: 3)
                    }
                    .frame(maxWidth: .infinity)
                }
                Button
                {
                    selectedTab = 1
                }label: {
                    VStack(spacing: 10) {
                        Text("Log In")
                            .font(.headline)
                            .foregroundColor(selectedTab == 1 ? green : .gray)
                        Rectangle()
                            .fill(selectedTab == 1 ? green : .clear)
                            .frame(height: 3)
                    }
                    .frame(maxWidth: .infinity)
                }
                
                
            }
            .padding(.horizontal, 25)
            
            if selectedTab == 0 {
                SignUpView()
            } else {
                LoginView()
            }
            

        }
        .background(
            Color("backgroundColor")
                .ignoresSafeArea()
        )
    }
}

#Preview {
    RegisterTabView()
}
