//
//  MockVenueUseCase.swift
//  Nearby
//
//  Created by Suman Gandhi on 10/09/25.
//

import Foundation
import MapKit
import SwiftData
@testable import Nearby

final class MockVenueUseCase: VenueUseCaseProtocol {
    var shouldThrow = false
    var mockVenues: [Venue] = []
    var mockSuggestions: [GeocodingResponse] = []
    
    func fetchSuggestions(query: String) async throws -> [GeocodingResponse] {
        if shouldThrow { throw NSError(domain: "Test", code: 1) }
        return mockSuggestions
    }
    
    func searchVenues(keyword: String, location: CLLocationCoordinate2D, context: ModelContext?) async throws -> [Venue] {
        if shouldThrow { throw NSError(domain: "Test", code: 2) }
        return mockVenues
    }
    
    func loadOfflineVenues(context: ModelContext) throws -> [Venue] {
        if shouldThrow { throw NSError(domain: "Test", code: 3) }
        return mockVenues
    }
}
