//
//  LoginView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 09/11/2026.
//


import SwiftUI
import SwiftData

struct LoginView: View {
    @Query private var users: [User]
    @State private var email: String = ""
    @State private var password: String = ""
    @State var message: String = ""
    @AppStorage("isLoggedIn") private var isLoggedIn = false
    @AppStorage("loggedInEmail") private var loggedInEmail = ""
    
    var body: some View {

        VStack(spacing: 20) {
            
            Spacer()
                .frame(height: 10)
            
            Text("Login")
                .foregroundColor(Color("PrimaryColor"))
                .font(.system(.largeTitle, design: .serif))
                .bold()
            
            Spacer()
                .frame(height: 10)
            //Email
            HStack{
                Image(systemName: "envelope")
                    .foregroundColor(Color("PrimaryColor"))
                    .padding(.leading, 5)
            TextField("Email", text: $email)
        }
                .padding()
                .background(Color(.white))
                .cornerRadius(18)
                    .overlay(RoundedRectangle(cornerRadius: 18)
                        .stroke(Color("PrimaryColor"), lineWidth: 1))
            
            Spacer()
                .frame(height: 10)
              //Password
            HStack{
                Image(systemName: "lock")
                    .foregroundColor(Color("PrimaryColor"))
                    .padding(.leading, 5)
            SecureField("Password", text: $password)
        }
                .padding()
                .background(Color(.white))
                .cornerRadius(18)
                    .overlay(RoundedRectangle(cornerRadius: 18)
                        .stroke(Color("PrimaryColor"), lineWidth: 1))
            Spacer()
                .frame(height: 10)
            
            Button {
                login()
                } label: {

                Text("Login")
                        .foregroundStyle(Color("backgroundColor"))
                        .frame(maxWidth: .infinity)
                        .frame(height: 45)
                        .background(Color("PrimaryColor"))
                        .clipShape(Capsule())
                    
            }
            Text(message)
                .foregroundColor(.red)
            HStack {
                Text("Don't have an account? ")
                    .foregroundColor(.gray)
                NavigationLink{
                    SignUpView()
                }label: {
                    Text("Sign up")
                        .font(.headline)
                        .foregroundStyle(.blue)
                        .underline()
                }
            }
            Spacer()

        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            Color("backgroundColor"))
        
    }
    func login() {
        if email.isEmpty || password.isEmpty {
            message = "Please fill in all fields"
        }  else {
            for user in users {
                if user.email == email.lowercased() &&
                    user.password == password {
                    loggedInEmail = email.lowercased()
                    isLoggedIn = true
                    message = ""
                    return
                }
            }
            message = "Invalid email or password"
        }
    }
}

#Preview {
    LoginView()
}

