//
//  VenueUseCase.swift
//  Nearby
//
//  Created by Suman Gandhi on 03/09/25.
//

import CoreLocation
import SwiftData

final class VenueUseCase: VenueUseCaseProtocol {
    private let repository: VenueRepositoryProtocol
    private var isVenueForCurrentLocation: Bool = false
    
    init(repository: VenueRepositoryProtocol) {
        self.repository = repository
    }
    
    func fetchSuggestions(query: String) async throws -> [GeocodingResponse] {
        try await repository.searchCities(query: query)
    }
    
    func searchVenues(
        keyword: String,
        location: CLLocationCoordinate2D,
        context: ModelContext?
    ) async throws -> [Venue] {
        let venues = try await repository.searchNearbyVenues(
            keyword: keyword,
            around: location
        )
        
        if let context = context, !isVenueForCurrentLocation {
            try repository.saveVenues(venues, context: context)
            isVenueForCurrentLocation = true
        }
        
        return venues
    }
    
    func loadOfflineVenues(context: ModelContext) throws -> [Venue] {
        try repository.loadOfflineVenues(context: context)
    }
}

