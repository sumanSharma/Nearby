//
//  Nearby.swift
//  Nearby
//
//  Created by Suman Gandhi on 05/09/25.
//

import SwiftData
import MapKit

protocol MapRepositoryProtocol {
    func searchCities(query: String) async throws -> [GeocodingResponse]
    func saveMapRegion(_ region: MKCoordinateRegion, context: ModelContext) throws
    func loadMapRegion(context: ModelContext) throws -> MKCoordinateRegion?
}
