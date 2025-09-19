//
//  MainTabViewModel.swift
//  Nearby
//
//  Created by Suman Gandhi on 31/08/25.
//

import Foundation

@MainActor
final class MainTabViewModel: ObservableObject {
    @Published var showLogoutAlert = false
    @Published var shouldShowLogin = false
    
    private let storage = UserStorage()
    
    func logout() {
        storage.logout()
        shouldShowLogin = true
    }
}

