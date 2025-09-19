//
//  SignUpView.swift
//  Nearby
//
//  Created by Suman Gandhi on 30/08/25.
//

import SwiftUI

struct SignUpView: View {
    @StateObject private var vm = AuthViewModel()
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        VStack(spacing: 20) {
            Text(Constants.GeneralMessage.signInButtonTitle)
                .font(.title2).bold()
                .padding(.top, 0)
            
            TextField(Constants.GeneralMessage.email, text: $vm.email)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.emailAddress)
            
            SecureField(Constants.GeneralMessage.password, text: $vm.password)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .textContentType(.password)
            
            SecureField(Constants.GeneralMessage.confimrPassword, text: $vm.confirmPassword)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .textContentType(.password)
            
            if let error = vm.errorMessage {
                Text(error)
                    .foregroundColor(.red)
                    .font(.caption)
            }
            
            Button(action: {
                vm.signUp()
                if vm.errorMessage == Constants.GeneralMessage.accountCreatedSuccessfully {
                    presentationMode.wrappedValue.dismiss()
                }
            }) {
                Text(Constants.GeneralMessage.signInButtonTitle)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            Spacer()
        }
        .padding()
        .navigationBarTitleDisplayMode(.inline)
    }
}
