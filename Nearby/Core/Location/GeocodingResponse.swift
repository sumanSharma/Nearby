//
//  GeocodingResponse.swift
//  Nearby
//
//  Created by Suman Gandhi on 01/09/25.
//

import Foundation
struct GeocodingResponse: Decodable, Identifiable {
    let id = UUID()
    let name: String
    let lat: Double
    let lon: Double
    let country: String?
    let state: String?

    private enum CodingKeys: String, CodingKey {
        case name, lat, lon, country, state
    }
}
