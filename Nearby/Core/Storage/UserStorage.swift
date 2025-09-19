//
//  UserStorage.swift
//  Nearby
//
//  Created by Suman Gandhi on 07/09/25.
//

import Foundation

class UserStorage {
    private let key = "registeredUsers"
    private let loggedInKey = "isLoggedIn"
    
    func saveUser(_ user: User) -> Bool {
        var users = fetchUsers()

        if users.contains(where: { $0.email == user.email }) {
            return false
        }

        var newUser = user
        // Save password in Keychain instead of UserDefaults
        KeychainHelper.save(user.password, forKey: user.email)
        newUser.password = ""
        
        users.append(newUser)
        if let data = try? JSONEncoder().encode(users) {
            UserDefaults.standard.set(data, forKey: key)
            return true
        }
        return false
    }
    
    func fetchUsers() -> [User] {
        guard let data = UserDefaults.standard.data(forKey: key),
              let users = try? JSONDecoder().decode([User].self, from: data) else {
            return []
        }
        return users
    }
    
    func validateUser(email: String, password: String) -> Bool {
        if let savedPassword = KeychainHelper.read(forKey: email),
           savedPassword == password {
            UserDefaults.standard.set(true, forKey: loggedInKey)
            return true
        }
        return false
    }
     
     func isUserLoggedIn() -> Bool {
         return UserDefaults.standard.bool(forKey: loggedInKey)
     }
     
     func logout() {
         UserDefaults.standard.set(false, forKey: loggedInKey)
     }
}
