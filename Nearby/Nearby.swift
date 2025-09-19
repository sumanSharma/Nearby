//
//  Nearby.swift
//  Nearby
//
//  Created by Suman Gandhi on 29/08/25.
//

import SwiftUI
import SwiftData

@main
struct Nearby: App {
    var body: some Scene {
        WindowGroup {
            SplashView()
        }
        .modelContainer(for: [VenueEntity.self, WeatherEntity.self, MapRegionEntity.self] )
    }
}
