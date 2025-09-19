//
//  MapUseCase.swift
//  Nearby
//
//  Created by Suman Gandhi on 05/09/25.
//

import Foundation
import MapKit
import SwiftData

final class MapUseCase: MapUseCaseProtocol {
    private let locationManager = CLLocationManager()
    private let geocoder = CLGeocoder()
    private let geoService: GeocodingServiceProtocol
    
    init(geoService: GeocodingServiceProtocol = GeocodingService()) {
        self.geoService = geoService
    }
    
    func getCurrentLocation() async throws -> CLLocationCoordinate2D {
        throw NSError(domain: "MapUseCase", code: 0, userInfo: [NSLocalizedDescriptionKey: "Use LocationManager for current location"])
    }
    
    func searchCities(query: String) async throws -> [GeocodingResponse] {
        try await geoService.searchCities(query: query)
    }
    
    // Search a location by city name
    func searchLocation(query: String) async throws -> CLLocationCoordinate2D? {
        try await withCheckedThrowingContinuation { continuation in
            geocoder.geocodeAddressString(query) { placemarks, error in
                if let coordinate = placemarks?.first?.location?.coordinate {
                    continuation.resume(returning: coordinate)
                } else if let error = error {
                    continuation.resume(throwing: error)
                } else {
                    continuation.resume(returning: nil)
                }
            }
        }
    }
}
