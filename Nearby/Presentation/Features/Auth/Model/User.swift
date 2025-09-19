//
//  User.swift
//  Nearby
//
//  Created by Suman Gandhi on 30/08/25.
//

import Foundation

struct User: Codable, Identifiable {
    let id: UUID
    let email: String
    var password: String
    
    init(email: String, password: String) {
        self.id = UUID()
        self.email = email
        self.password = password
    }
}

