//
//  LogoutToolbarModifier.swift
//  Nearby
//
//  Created by Suman Gandhi on 08/09/25.
//

import SwiftUI

struct LogoutToolbarModifier: ViewModifier {
    @ObservedObject var viewModel: MainTabViewModel

    func body(content: Content) -> some View {
        content
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        viewModel.showLogoutAlert = true
                    } label: {
                        Image(systemName: "rectangle.portrait.and.arrow.right")
                            .imageScale(.large)
                            .foregroundColor(.blue)
                    }
                }
            }
    }
}

extension View {
    func withLogoutToolbar(viewModel: MainTabViewModel) -> some View {
        self.modifier(LogoutToolbarModifier(viewModel: viewModel))
    }
}
