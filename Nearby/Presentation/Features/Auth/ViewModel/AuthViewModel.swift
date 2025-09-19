//
//  AuthViewModel.swift
//  Nearby
//
//  Created by Suman Gandhi on 30/08/25.
//

//  ViewModel responsible for handling user authentication.
//  It communicates with the Repository layer to validate login credentials
//  and exposes authentication state to the View.


import Foundation
import SwiftUI

class AuthViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var confirmPassword = ""
    @Published var isLoggedIn = false
    @Published var errorMessage: String?
    
    private let storage = UserStorage()
    
    func signUp() {
        
        // Empty check validation
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = Constants.ErrorMessages.emailPasswordEmptyError
            return
        }
        
        // Email validation
          guard isValidEmail(email) else {
              errorMessage = "Please enter a valid email address."
              return
          }
          
          // Password validation
          guard isValidPassword(password) else {
              errorMessage = "Password must be at least 8 characters long, include 1 uppercase letter, 1 number, and 1 special character."
              return
          }
        
        // Confirm password validation
        guard password == confirmPassword else {
            errorMessage = Constants.ErrorMessages.passwordMismatchError
            return
        }
        
        // Save user if not exists
        let user = User(email: email, password: password)
        if storage.saveUser(user) {
            errorMessage = Constants.GeneralMessage.accountCreatedSuccessfully
        } else {
            //If user already exist
            errorMessage = Constants.ErrorMessages.userExistsError
        }
        
        email = ""
        password = ""
        confirmPassword = ""
    }
    
    private func isValidEmail(_ email: String) -> Bool {
        // Validate email id using regex
        let emailRegex = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        return NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email)
    }

    private func isValidPassword(_ password: String) -> Bool {
        //Make valid password using regex with following condition
        // at least 8 chars, 1 uppercase, 1 number, 1 special char
        let passwordRegex = #"^(?=.*[A-Z])(?=.*\d)(?=.*[!@#$&*]).{8,}$"#
        return NSPredicate(format: "SELF MATCHES %@", passwordRegex).evaluate(with: password)
    }
    
    func signIn() {
        if storage.validateUser(email: email, password: password) {
            isLoggedIn = true
            errorMessage = nil
        } else {
            errorMessage = Constants.ErrorMessages.invalidCredentialsError
        }
    }
}
