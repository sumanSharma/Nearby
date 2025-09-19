//
//  WeatherServiceProtocol.swift
//  Nearby
//
//  Created by Suman Gandhi on 01/09/25.
//

import Foundation

protocol WeatherServiceProtocol {
    func getWeather(lat: Double, lon: Double) async throws -> WeatherResponse
}
