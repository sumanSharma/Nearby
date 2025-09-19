//
//  MockWeatherUseCase.swift
//  Nearby
//
//  Created by Suman Gandhi on 10/09/25.
//

import Foundation
import SwiftData
@testable import Nearby

final class MockWeatherUseCase: WeatherUseCaseProtocol {
    var shouldFail = false
    var mockWeather: WeatherResponse?
    var mockSuggestions: [GeocodingResponse] = []

    func fetchSuggestions(query: String) async throws -> [GeocodingResponse] {
         mockSuggestions
     }
    
    func getWeather(
        lat: Double,
        lon: Double,
        city: String,
        context: ModelContext?
    ) async -> Result<WeatherResponse, Error> {
        if shouldFail {
            return .failure(NSError(domain: "Test", code: 1))
        }
        if let weather = mockWeather {
            return .success(weather)
        }
        return .failure(NSError(domain: "Test", code: 2))
    }

    func getOfflineWeather(context: ModelContext?) -> WeatherResponse? {
        return mockWeather
    }
}
