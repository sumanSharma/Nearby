//
//  WeatherRepository.swift
//  Nearby
//
//  Created by Suman Gandhi on 06/09/25.
//

import CoreLocation
import Foundation
import MapKit
import SwiftData

final class WeatherRepository: WeatherRepositoryProtocol {

    private let service: WeatherServiceProtocol
    private let geoService: GeocodingServiceProtocol

    init(service: WeatherServiceProtocol, geoService: GeocodingServiceProtocol) {
        self.service = service
        self.geoService = geoService
    }
    
    func searchCities(query: String) async throws -> [GeocodingResponse] {
        try await geoService.searchCities(query: query)
    }
    
    func fetchWeather(lat: Double, lon: Double) async throws -> WeatherResponse {
        try await service.getWeather(lat: lat, lon: lon)
    }

    func fetchCachedWeather(context: ModelContext) -> WeatherEntity? {
        do {
            let request = FetchDescriptor<WeatherEntity>(
                sortBy: [SortDescriptor(\.timestamp, order: .reverse)]
            )
            return try context.fetch(request).first
        } catch {
            print("Failed to fetch cached weather: \(error)")
            return nil
        }
    }

    func saveWeatherLocally(_ weather: WeatherResponse, city: String, lat: Double, lon: Double, context: ModelContext) {
        do {
            let oldEntities = try context.fetch(FetchDescriptor<WeatherEntity>())
            for entity in oldEntities { context.delete(entity) }

            let entity = WeatherEntity(
                city: city,
                temperature: "\(weather.temperature) °C",
                feelsLike: "\(weather.feelsLike) °C",
                humidity: weather.humidity,
                windSpeed: weather.windSpeed,
                weatherDescription: weather.condition,
                weatherIcon: mapDescriptionToIcon(weather.condition),
                latitude: lat,
                longitude: lon
            )
            context.insert(entity)
            try context.save()
        } catch {
            print("Failed to save weather locally: \(error)")
        }
    }

    private func mapDescriptionToIcon(_ desc: String) -> String {
        switch desc.lowercased() {
        case let d where d.contains("clear"): return "sun.max.fill"
        case let d where d.contains("clouds"): return "cloud.fill"
        case let d where d.contains("rain"): return "cloud.rain.fill"
        case let d where d.contains("snow"): return "snow"
        case let d where d.contains("thunderstorm"): return "cloud.bolt.rain.fill"
        default: return "cloud.fill"
        }
    }
}
