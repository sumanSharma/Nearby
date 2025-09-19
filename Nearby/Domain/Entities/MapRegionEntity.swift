//
//  MapRegionEntity.swift
//  Nearby
//
//  Created by Suman Gandhi on 05/09/25.
//

import SwiftData
import MapKit

@Model
final class MapRegionEntity {
    var id: UUID = UUID()
    var centerLatitude: Double
    var centerLongitude: Double
    var spanLatitudeDelta: Double
    var spanLongitudeDelta: Double

    init(region: MKCoordinateRegion) {
        self.centerLatitude = region.center.latitude
        self.centerLongitude = region.center.longitude
        self.spanLatitudeDelta = region.span.latitudeDelta
        self.spanLongitudeDelta = region.span.longitudeDelta
    }

    func toMKCoordinateRegion() -> MKCoordinateRegion {
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: centerLatitude, longitude: centerLongitude),
            span: MKCoordinateSpan(latitudeDelta: spanLatitudeDelta, longitudeDelta: spanLongitudeDelta)
        )
    }
}
