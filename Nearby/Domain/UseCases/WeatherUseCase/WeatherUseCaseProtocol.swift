//
//  WeatherUseCaseProtocol.swift
//  Nearby
//
//  Created by Suman Gandhi on 05/09/25.
//

import CoreLocation
import SwiftData

protocol WeatherUseCaseProtocol {
    func fetchSuggestions(query: String) async throws -> [GeocodingResponse]
    func getWeather(lat: Double, lon: Double, city: String, context: ModelContext?) async -> Result<WeatherResponse, Error>
    func getOfflineWeather(context: ModelContext?) -> WeatherResponse?
}


