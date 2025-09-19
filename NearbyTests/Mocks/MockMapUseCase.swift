//
//  MockMapUseCase.swift
//  Nearby
//
//  Created by Suman Gandhi on 10/09/25.
//

import XCTest
import MapKit
@testable import Nearby

// Mock MapUseCase
final class MockMapUseCase: MapUseCaseProtocol {
    var shouldThrow = false
    var mockCoordinate: CLLocationCoordinate2D?
    var mockSuggestions: [GeocodingResponse] = []
    
    func getCurrentLocation() async throws -> CLLocationCoordinate2D {
        if shouldThrow { throw NSError(domain: "TestError", code: 1) }
        return mockCoordinate ?? CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194)
    }
    
    func searchLocation(query: String) async throws -> CLLocationCoordinate2D? {
        if shouldThrow { throw NSError(domain: "TestError", code: 2) }
        return mockCoordinate
    }
    
    func searchCities(query: String) async throws -> [GeocodingResponse] {
        if shouldThrow { throw NSError(domain: "TestError", code: 3) }
        return mockSuggestions
    }
}
