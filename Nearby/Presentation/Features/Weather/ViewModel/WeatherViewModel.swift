//
//  WeatherViewModel.swift
//  Nearby
//
//  Created by Suman Gandhi on 06/09/25.
//

import CoreLocation
import Foundation
import SwiftData

@MainActor
class WeatherViewModel: ObservableObject {

    @Published var city: String = ""
    @Published var searchQuery: String = ""
    @Published var temperature: String = ""
    @Published var feelsLike: String = ""
    @Published var humidity: Int?
    @Published var windSpeed: Double?
    @Published var weatherDescription: String = ""
    @Published var weatherIcon: String?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var suggestions: [GeocodingResponse] = []
    @Published var coordinate: CLLocationCoordinate2D?
    @Published var isWeatherForCurrentLocation: Bool = false

    //  Dependencies
    private let geoService: GeocodingServiceProtocol
    private let weatherUseCase: WeatherUseCaseProtocol

       init(geoService: GeocodingServiceProtocol, weatherUseCase: WeatherUseCaseProtocol) {
           self.geoService = geoService
           self.weatherUseCase = weatherUseCase
       }
    
    // Fetch weather for Current Location
    func fetchWeatherForCurrentLocation(
        _ coordinate: CLLocationCoordinate2D,
        context: ModelContext?
    ) async {
        self.coordinate = coordinate

        do {
            let placemarks = try await CLGeocoder().reverseGeocodeLocation(
                CLLocation(latitude: coordinate.latitude, longitude: coordinate.longitude)
            )
            if let placemark = placemarks.first {
                city = placemark.locality ?? placemark.administrativeArea
                    ?? placemark.country ?? "Unknown"
            }
        } catch {
            if city.isEmpty { city = "Unknown" }
            print("Geocoding failed:", error.localizedDescription)
        }

        await fetchWeatherForCoordinates(lat: coordinate.latitude, lon: coordinate.longitude, context: context)
    }

    // Fetch Weather using coordinates
    func fetchWeatherForCoordinates(
        lat: Double,
        lon: Double,
        context: ModelContext?
    ) async {
        isLoading = true
        errorMessage = nil

        let result = await weatherUseCase.getWeather(lat: lat, lon: lon,city: city, context: context)
        switch result {
        case .success(let weather):
            updateWeatherProperties(with: weather)
        case .failure:
            errorMessage = Constants.ErrorMessages.weatherFetchFailed
        }

        isLoading = false
    }

    // Fetch searched city Suggestions
    func fetchSuggestions() async {
        guard !searchQuery.isEmpty else {
            suggestions = []
            return
        }
        
        do {
            suggestions = try await weatherUseCase.fetchSuggestions(query: searchQuery)
        } catch {
            suggestions = []
            print("Error fetching suggestions:", error.localizedDescription)
        }
    }
    
    func selectSuggestion(_ suggestion: GeocodingResponse, context: ModelContext?) async {
            city = suggestion.name
            searchQuery = suggestion.name
            suggestions = []
            coordinate = CLLocationCoordinate2D(latitude: suggestion.lat, longitude: suggestion.lon)

            await fetchWeatherForCoordinates(lat: suggestion.lat, lon: suggestion.lon, context: context)
        }

    private func updateWeatherProperties(with weather: WeatherResponse) {
        temperature = String(format: "%.1f °C", weather.temperature)
        feelsLike = String(format: "%.1f °C", weather.feelsLike)
        humidity = weather.humidity
        windSpeed = weather.windSpeed
        weatherDescription = weather.condition
        weatherIcon = mapDescriptionToIcon(weather.condition)
    }
    
    func loadOfflineWeather(context: ModelContext?) {
        if let weather = weatherUseCase.getOfflineWeather(context: context) {
            self.city = weather.city
            self.temperature = "\(weather.temperature) °C"
            self.feelsLike = "\(weather.feelsLike) °C"
            self.humidity = weather.humidity
            self.windSpeed = weather.windSpeed
            self.weatherDescription = weather.condition
            self.weatherIcon = "cloud.sun.fill"
        } else {
            self.errorMessage = Constants.ErrorMessages.weatherFetchFailed
        }
    }

    private func mapDescriptionToIcon(_ desc: String) -> String {
        switch desc.lowercased() {
        case let d where d.contains(Constants.weatherCodeMessage.clearCode):
            return "sun.max.fill"
        case let d where d.contains(Constants.weatherCodeMessage.cloudsCode):
            return "cloud.fill"
        case let d where d.contains(Constants.weatherCodeMessage.rainCode):
            return "cloud.rain.fill"
        case let d where d.contains(Constants.weatherCodeMessage.snowCode):
            return "snow"
        case let d where d.contains(Constants.weatherCodeMessage.thunderstormCode):
            return "cloud.bolt.rain.fill"
        default:
            return "cloud.fill"
        }
    }
}
