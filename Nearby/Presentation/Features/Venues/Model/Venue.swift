//
//  Venue.swift
//  Nearby
//
//  Created by Suman Gandhi on 03/09/25.
//

import Foundation
import CoreLocation

struct Venue: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D
    let phoneNumber: String?
    let url: URL?
    let address: String?
    
    static func == (lhs: Venue, rhs: Venue) -> Bool {
        return lhs.id == rhs.id
            && lhs.name == rhs.name
            && lhs.coordinate.latitude == rhs.coordinate.latitude
            && lhs.coordinate.longitude == rhs.coordinate.longitude
            && lhs.phoneNumber == rhs.phoneNumber
            && lhs.url == rhs.url
            && lhs.address == rhs.address
    }
}
