//
//  MockGeocodingService.swift
//  Nearby
//
//  Created by Suman Gandhi on 10/09/25.
//

import Foundation
@testable import Nearby

final class MockGeocodingService: GeocodingServiceProtocol {
    var shouldThrow = false
    var mockSuggestions: [GeocodingResponse] = []
    
    func searchCities(query: String) async throws -> [GeocodingResponse] {
        if shouldThrow { throw NSError(domain: "Test", code: 1) }
        return mockSuggestions
    }
}

extension GeocodingResponse {
    init(name: String, lat: Double, lon: Double) {
        self.init(name: name, lat: lat, lon: lon, country: nil, state: nil)
    }
}

