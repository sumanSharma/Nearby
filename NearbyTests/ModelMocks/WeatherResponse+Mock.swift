//
//  WeatherResponse+Mock.swift
//  Nearby
//
//  Created by Suman Gandhi on 10/09/25.
//

@testable import Nearby

extension WeatherResponse {
    static func mockClear() -> WeatherResponse {
        WeatherResponse(
            temperature: 20,
            feelsLike: 19,
            humidity: 70,
            windSpeed: 5,
            condition: "Clear",
            city: "Delhi"
        )
    }
    
    static func mockCloudy() -> WeatherResponse {
        WeatherResponse(
            temperature: 22,
            feelsLike: 21,
            humidity: 60,
            windSpeed: 3,
            condition: "Clouds",
            city: "Pune"
        )
    }
}

