//
//  SplashView.swift
//  Nearby
//
//  Created by Suman Gandhi on 29/08/25.
//

import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    @State private var isLoggedIn = false
    private let storage = UserStorage()
    
    var body: some View {
        ZStack {
            if isActive {
                if isLoggedIn {
                    MainTabView()
                } else {
                    SignInView()
                }
            } else {
                VStack {
                    Spacer()
                    
                    Image(systemName: "location.north.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                        .foregroundColor(.blue)
                    
                    Text("NearBy")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.black)
                        .padding(.top, 12)
                    
                    Spacer()
                    
                    VStack(spacing: 12) {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .blue))
                        
                        Text("Discovering places nearby you…")
                            .font(.footnote)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer().frame(height: 40)
                }
                .padding()
                .onAppear {
                    isLoggedIn = storage.isUserLoggedIn()
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                        withAnimation {
                            isActive = true
                        }
                    }
                }
            }
        }
    }
}
