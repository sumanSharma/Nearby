//
//  VenueUseCaseProtocol.swift
//  Nearby
//
//  Created by Suman Gandhi on 03/09/25.
//

import CoreLocation
import SwiftData

protocol VenueUseCaseProtocol {
    func fetchSuggestions(query: String) async throws -> [GeocodingResponse]
    func searchVenues(
        keyword: String,
        location: CLLocationCoordinate2D,
        context: ModelContext?
    ) async throws -> [Venue]
    func loadOfflineVenues(context: ModelContext) throws -> [Venue]
}
