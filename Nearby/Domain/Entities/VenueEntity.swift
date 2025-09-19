//
//  VenueEntity.swift
//  Nearby
//
//  Created by Suman Gandhi on 03/09/25.
//

import Foundation
import SwiftData

@Model
final class VenueEntity {
    @Attribute(.unique) var id: String
    var name: String
    var address: String?
    var phoneNumber: String?
    var url: URL?
    var latitude: Double
    var longitude: Double

    init(
        id: String,
        name: String,
        address: String? = nil,
        phoneNumber: String? = nil,
        url: URL? = nil,
        latitude: Double,
        longitude: Double
    ) {
        self.id = id
        self.name = name
        self.address = address
        self.phoneNumber = phoneNumber
        self.url = url
        self.latitude = latitude
        self.longitude = longitude
    }
}
