//
//  MapUseCaseProtocol.swift
//  Nearby
//
//  Created by Suman Gandhi on 05/09/25.
//

import CoreLocation

protocol MapUseCaseProtocol {
    func getCurrentLocation() async throws -> CLLocationCoordinate2D
    func searchLocation(query: String) async throws -> CLLocationCoordinate2D?
    func searchCities(query: String) async throws -> [GeocodingResponse]
}
