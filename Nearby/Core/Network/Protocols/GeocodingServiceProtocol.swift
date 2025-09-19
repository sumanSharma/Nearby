//
//  GeocodingServiceProtocol.swift
//  Nearby
//
//  Created by Suman Gandhi on 01/09/25.
//

import Foundation

protocol GeocodingServiceProtocol {
    func searchCities(query: String) async throws -> [GeocodingResponse]
}
