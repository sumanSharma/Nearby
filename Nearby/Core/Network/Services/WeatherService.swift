//
//  WeatherService.swift
//  Nearby
//
//  Created by Suman Gandhi on 01/09/25.
//

import Foundation

final class WeatherService : WeatherServiceProtocol {
    func getWeather(lat: Double, lon: Double) async throws -> WeatherResponse {
        let urlString = "https://api.open-meteo.com/v1/forecast?latitude=\(lat)&longitude=\(lon)&current_weather=true"
        let url = URL(string: urlString)!
        return try await NetworkManager.shared.request(url: url)
    }
}
