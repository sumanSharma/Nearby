//
//  MainTabView.swift
//  Nearby
//
//  Created by Suman Gandhi on 31/08/25.
//

import SwiftUI

struct MainTabView: View {
    private let dependencies = AppDependencies()
    @StateObject private var viewModel = MainTabViewModel()
    @Environment(\.modelContext) private var context

    var body: some View {
        TabView {
            NavigationView {
                VenueListView(dependencies: dependencies)
                    .navigationTitle(Constants.GeneralMessage.veneuTitle)
                    .withLogoutToolbar(viewModel: viewModel)
            }
            // This tab shows the venues for searched city
            // and by default for current location
            .tabItem {
                Label(
                    Constants.GeneralMessage.veneuTitle,
                    systemImage: "mappin.and.ellipse"
                )
            }

            NavigationView {
                WeatherView()
                    .navigationTitle(Constants.GeneralMessage.weatherTitle)
                    .withLogoutToolbar(viewModel: viewModel)
            }
            // This tab shows the weather for searched city
            // and by default for current location
            .tabItem {
                Label(
                    Constants.GeneralMessage.weatherTitle,
                    systemImage: "cloud.sun"
                )
            }

            NavigationView {
                MapView(context: context)
                    .navigationTitle(Constants.GeneralMessage.mapTitle)
                    .withLogoutToolbar(viewModel: viewModel)
            }
            // This tab shows the location in map for searched city
            // and by default for current location
            .tabItem {
                Label(
                    Constants.GeneralMessage.mapTitle,
                    systemImage: "map.fill"
                )
            }
        }
        .alert(
            Constants.GeneralMessage.logoutConfirmation,
            isPresented: $viewModel.showLogoutAlert
        ) {
            Button(Constants.GeneralMessage.cancel, role: .cancel) {}
            Button(Constants.GeneralMessage.logout, role: .destructive) {
                viewModel.logout()
            }
        }
        .fullScreenCover(isPresented: $viewModel.shouldShowLogin) {
            SignInView()
        }
    }
}
