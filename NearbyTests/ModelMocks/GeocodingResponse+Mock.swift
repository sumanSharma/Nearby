//
//  GeocodingResponse+Mock.swift
//  Nearby
//
//  Created by Suman Gandhi on 10/09/25.
//

@testable import Nearby

extension GeocodingResponse {
    static func mockDelhi() -> GeocodingResponse {
        GeocodingResponse(name: "Delhi", lat: 28.6, lon: 77.2)
    }
    static func mockPune() -> GeocodingResponse {
        GeocodingResponse(name: "Pune", lat: 18.5, lon: 73.9)
    }
}
