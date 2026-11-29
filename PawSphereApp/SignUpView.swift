//
//  SignUpView.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 09/11/2026.
//


import SwiftUI
import SwiftData

struct SignUpView: View {
    @Environment(\.modelContext) private var context
    @Query private var users: [User]
    
    @State private var email: String = ""
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var passwordConfirmation: String = ""
    @State private var message = ""
    @State private var isRegistered = false
    

    var body: some View {

        VStack(spacing: 20){
            
            Spacer()
                .frame(height: 10)
            
            Text("Sign Up")
                .foregroundColor(Color("PrimaryColor"))
                .font(.system(.largeTitle, design: .serif))
                .bold()
            
            Spacer()
                .frame(height: 10)
            //Email
            HStack{
                Image(systemName: "envelope")
                    .foregroundColor(Color("PrimaryColor"))
                TextField("Email", text: $email)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
            }
            .padding()
            .background(Color(.white))
            .cornerRadius(18)
                .overlay(RoundedRectangle(cornerRadius: 18)
                    .stroke(Color("PrimaryColor"), lineWidth: 1))
            
            Spacer()
                .frame(height: 10)
            //Username
            HStack{
                Image(systemName: "person")
                    .foregroundColor(Color("PrimaryColor"))
                TextField("Username", text: $username)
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
                SecureField("Password", text: $password)
                
            }
            .padding()
            .background(Color.white)
            .cornerRadius(18)
                    .overlay(RoundedRectangle(cornerRadius: 18)
                        .stroke(Color("PrimaryColor"), lineWidth: 1))
            
            Spacer()
                .frame(height: 10)
            //Confirm Password
            HStack{
                Image(systemName: "checkmark.shield")
                    .foregroundColor(Color("PrimaryColor"))
            SecureField("Confirm Password", text: $passwordConfirmation)
                
        }
            .padding()
            .background(Color(.white))
            .cornerRadius(18)
                .overlay(RoundedRectangle(cornerRadius: 18)
                    .stroke(Color("PrimaryColor"), lineWidth: 1))
            Spacer()
                .frame(height: 10)
            Button {
                register()
            } label: {
                Text("Create Account")
                    .foregroundStyle(Color("backgroundColor"))
                    .frame(maxWidth: .infinity)
                    .frame(height: 45)
                    .background(Color("PrimaryColor"))
                    .clipShape(Capsule())
            }
            Text(message)
                .foregroundColor(
                    isRegistered && !message.isEmpty ? .green : .red
                )
            HStack{
                Text("Already have an account?")
                    .foregroundColor(.gray)
                NavigationLink(destination: LoginView()) {
                    Text("Login here")
                        .font(.headline)
                        .foregroundStyle(.blue)
                        .underline()
                }
            }

            Spacer()

        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color("backgroundColor"))
    
        .navigationDestination(isPresented: $isRegistered) {
            MainTabView()
                .navigationBarBackButtonHidden(true)
        }
    }
    func register() {
        let cleanEmail = email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let cleanUsername = username.trimmingCharacters(in: .whitespacesAndNewlines)
        
        if cleanEmail.isEmpty || cleanUsername.isEmpty || password.isEmpty
            || passwordConfirmation.isEmpty {
            message = "Please fill in all fields"
            
        }else if !cleanEmail.contains("@") || !cleanEmail.contains(".") {
            message = "Please enter a valid email"
        }else if users.contains(where: {$0.username == cleanUsername}) {
            message = "That username is already taken"
        }
        else{
            let newUser = User(
                email: cleanEmail,
                username: cleanUsername,
                password: password
            )
            context.insert(newUser)
            do {
                try context.save()
                message = "User created successfully"
                isRegistered = true
            } catch {
                message = "Failed to create user: \(error.localizedDescription)"
            }
            }
        }
    }

#Preview {
    NavigationStack{
        SignUpView()
    }
    .modelContainer(for: User.self, inMemory: true)
}
