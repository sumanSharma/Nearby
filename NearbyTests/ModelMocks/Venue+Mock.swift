//
//  Venue+Mock.swift
//  Nearby
//
//  Created by Suman Gandhi on 10/09/25.
//

import CoreLocation
import Foundation
@testable import Nearby

extension Venue {
    static func mockCafe() -> Venue {
        Venue(
            name: "Cafe Test",
            coordinate: CLLocationCoordinate2D(latitude: 0, longitude: 0),
            phoneNumber: "1234567890",
            url: URL(string: "https://cafe.test"),
            address: "123 Test Street"
        )
    }
}
