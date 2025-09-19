//
//  WeatherUseCase.swift
//  Nearby
//
//  Created by Suman Gandhi on 05/09/25.
//

import CoreLocation
import SwiftData

final class WeatherUseCase: WeatherUseCaseProtocol {
    private let repository: WeatherRepositoryProtocol
    private var isWeatherForCurrentLocation: Bool = false

    init(repository: WeatherRepositoryProtocol) {
        self.repository = repository
    }
    
    func fetchSuggestions(query: String) async throws -> [GeocodingResponse] {
        try await repository.searchCities(query: query)
    }

    func getWeather(lat: Double, lon: Double,city: String, context: ModelContext?) async -> Result<WeatherResponse, Error> {
        do {
            let weather = try await repository.fetchWeather(lat: lat, lon: lon)

            if let context = context, !isWeatherForCurrentLocation {
                repository.saveWeatherLocally(weather, city: city, lat: lat, lon: lon, context: context)
                isWeatherForCurrentLocation = true
            }

            return .success(weather)
        } catch {
            if let context = context, let cached = repository.fetchCachedWeather(context: context) {
                print("Loaded offline weather for city: \(cached.city)")
                return .success(
                    WeatherResponse(
                        temperature: Double(cached.temperature.replacingOccurrences(of: " °C", with: "")) ?? 0,
                        feelsLike: Double(cached.feelsLike.replacingOccurrences(of: " °C", with: "")) ?? 0,
                        humidity: cached.humidity ?? 0,
                        windSpeed: cached.windSpeed ?? 0,
                        condition: cached.weatherDescription,
                        city: cached.city
                    )
                )
            }
            return .failure(error)
        }
    }
    
    func getOfflineWeather(context: ModelContext?) -> WeatherResponse? {
        guard let context = context else { return nil }
        if let cached = repository.fetchCachedWeather(context: context) {
            return WeatherResponse(
                temperature: Double(cached.temperature.replacingOccurrences(of: " °C", with: "")) ?? 0,
                feelsLike: Double(cached.feelsLike.replacingOccurrences(of: " °C", with: "")) ?? 0,
                humidity: cached.humidity ?? 0,
                windSpeed: cached.windSpeed ?? 0,
                condition: cached.weatherDescription,
                city: cached.city
            )
        }
        return nil
    }
}

