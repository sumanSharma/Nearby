//
//  WeatherRepositoryProtocol.swift
//  Nearby
//
//  Created by Suman Gandhi on 05/09/25.
//

import CoreLocation
import SwiftData

protocol WeatherRepositoryProtocol {
    func searchCities(query: String) async throws -> [GeocodingResponse]
    func fetchWeather(lat: Double, lon: Double) async throws -> WeatherResponse
    func fetchCachedWeather(context: ModelContext) -> WeatherEntity?
    func saveWeatherLocally(_ weather: WeatherResponse, city: String, lat: Double, lon: Double, context: ModelContext)
}
