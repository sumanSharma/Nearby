//
//  Nearby.swift
//  Nearby
//
//  Created by Suman Gandhi on 03/09/25.
//

import CoreLocation
import SwiftData

protocol VenueRepositoryProtocol {
    func searchCities(query: String) async throws -> [GeocodingResponse]
    func searchNearbyVenues(
        keyword: String,
        around location: CLLocationCoordinate2D
    ) async throws -> [Venue]
    func saveVenues(_ venues: [Venue], context: ModelContext) throws
    func loadOfflineVenues(context: ModelContext) throws -> [Venue]
}
