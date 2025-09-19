//
//  SignInView.swift
//  Nearby
//
//  Created by Suman Gandhi on 30/08/25.
//

import SwiftUI
enum Route: Hashable {
    case signUp
    case weather
}

struct SignInView: View {
    @StateObject private var vm = AuthViewModel()
    @State private var path = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $path) {
            VStack(spacing: 20) {
                Text(Constants.GeneralMessage.signInTitle)
                    .font(.title2).bold()
                    .padding(.top, 20)
                
                TextField(Constants.GeneralMessage.email, text: $vm.email)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .keyboardType(.emailAddress)
                
                SecureField(Constants.GeneralMessage.password, text: $vm.password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                
                if let error = vm.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.caption)
                }
                
                Button {
                    vm.signIn()
                    if vm.isLoggedIn {
                        path.append(Route.weather)
                    }
                } label: {
                    Text(Constants.GeneralMessage.signInButtonTitle)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                Spacer()
                HStack {
                    Text(Constants.GeneralMessage.dontHaveAccount)
                    NavigationLink(value: Route.signUp) {
                        Text(Constants.GeneralMessage.signUpButtonTitle)
                            .foregroundColor(.blue)
                    }
                }
                .padding(.bottom, 20)
            }
            .padding()
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .signUp:
                    SignUpView()
                case .weather:
                    MainTabView()
                        .navigationBarBackButtonHidden(true)
                        .navigationBarHidden(true)
                }
            }
        }
    }
}
