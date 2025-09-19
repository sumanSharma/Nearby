//
//  WeatherEntity.swift
//  Nearby
//
//  Created by Suman Gandhi on 05/09/25.
//

import Foundation
import SwiftData
import CoreLocation

@Model
final class WeatherEntity {
    @Attribute(.unique) var id: String
    var city: String
    var temperature: String
    var feelsLike: String
    var humidity: Int?
    var windSpeed: Double?
    var weatherDescription: String
    var weatherIcon: String?
    var latitude: Double
    var longitude: Double
    var timestamp: Date

    init(
        id: String = UUID().uuidString,
        city: String,
        temperature: String,
        feelsLike: String,
        humidity: Int? = nil,
        windSpeed: Double? = nil,
        weatherDescription: String,
        weatherIcon: String? = nil,
        latitude: Double,
        longitude: Double,
        timestamp: Date = .now
    ) {
        self.id = id
        self.city = city
        self.temperature = temperature
        self.feelsLike = feelsLike
        self.humidity = humidity
        self.windSpeed = windSpeed
        self.weatherDescription = weatherDescription
        self.weatherIcon = weatherIcon
        self.latitude = latitude
        self.longitude = longitude
        self.timestamp = timestamp
    }
}
