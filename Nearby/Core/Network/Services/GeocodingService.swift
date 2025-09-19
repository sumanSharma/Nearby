//
//  GeocodingService.swift
//  Nearby
//
//  Created by Suman Gandhi on 01/09/25.
//

import Foundation

final class GeocodingService: GeocodingServiceProtocol {
    private let apiKey = "a68424d688b1b53fd63951473e7da9d1" //openweather API Key

    func searchCities(query: String) async throws -> [GeocodingResponse] {
        let encoded = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
        let urlString = "https://api.openweathermap.org/geo/1.0/direct?q=\(encoded)&limit=5&appid=\(apiKey)"
        let url = URL(string: urlString)!
        return try await NetworkManager.shared.request(url: url)
    }
}
