//
//  VenueRepository.swift
//  Nearby
//
//  Created by Suman Gandhi on 03/09/25.
//

import CoreLocation
import Foundation
import MapKit
import SwiftData

final class VenueRepository: VenueRepositoryProtocol {
    private let geoService: GeocodingServiceProtocol

    init(geoService: GeocodingServiceProtocol) {
        self.geoService = geoService
    }

    func searchCities(query: String) async throws -> [GeocodingResponse] {
        try await geoService.searchCities(query: query)
    }

    func searchNearbyVenues(
        keyword: String,
        around location: CLLocationCoordinate2D
    ) async throws -> [Venue] {
        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = keyword
        request.region = MKCoordinateRegion(
            center: location,
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        )

        let search = MKLocalSearch(request: request)
        let response = try await search.start()

        return response.mapItems.map {
            Venue(
                name: $0.name ?? "Unknown",
                coordinate: $0.placemark.coordinate,
                phoneNumber: $0.phoneNumber,
                url: $0.url,
                address: $0.placemark.title
            )
        }
    }

    func saveVenues(_ venues: [Venue], context: ModelContext) throws {
        let request = FetchDescriptor<VenueEntity>()
        let oldVenues = try context.fetch(request)
        for old in oldVenues {
            context.delete(old)
        }

        for venue in venues {
            let entity = VenueEntity(
                id: venue.id.uuidString,
                name: venue.name,
                address: venue.address,
                phoneNumber: venue.phoneNumber,
                url: venue.url,
                latitude: venue.coordinate.latitude,
                longitude: venue.coordinate.longitude
            )
            context.insert(entity)
        }

        try context.save()
    }

    func loadOfflineVenues(context: ModelContext) throws -> [Venue] {
        let request = FetchDescriptor<VenueEntity>()
        let savedVenues = try context.fetch(request)

        return savedVenues.map {
            Venue(
                name: $0.name,
                coordinate: CLLocationCoordinate2D(
                    latitude: $0.latitude,
                    longitude: $0.longitude
                ),
                phoneNumber: $0.phoneNumber,
                url: $0.url,
                address: $0.address
            )
        }
    }
}
