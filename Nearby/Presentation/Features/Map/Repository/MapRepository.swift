//
//  MapRepository.swift
//  Nearby
//
//  Created by Suman Gandhi on 05/09/25.
//

import Foundation
import CoreLocation
import MapKit
import SwiftData

final class MapRepository: MapRepositoryProtocol {
    private let geoService: GeocodingServiceProtocol

    init(geoService: GeocodingServiceProtocol) {
        self.geoService = geoService
    }

    func searchCities(query: String) async throws -> [GeocodingResponse] {
        try await geoService.searchCities(query: query)
    }

    func saveMapRegion(_ region: MKCoordinateRegion, context: ModelContext) throws {
        // Delete existing map region
        let fetchDescriptor = FetchDescriptor<MapRegionEntity>(sortBy: [])
        let existingRegions = try context.fetch(fetchDescriptor)
        for regionEntity in existingRegions {
            context.delete(regionEntity)
        }

        // Insert new map region
        let entity = MapRegionEntity(region: region)
        context.insert(entity)

        try context.save()
    }

    func loadMapRegion(context: ModelContext) throws -> MKCoordinateRegion? {
        let fetchDescriptor = FetchDescriptor<MapRegionEntity>(sortBy: [.init(\.id, order: .forward)])
        if let entity = try context.fetch(fetchDescriptor).last {
            return entity.toMKCoordinateRegion()
        }
        return nil
    }
}
