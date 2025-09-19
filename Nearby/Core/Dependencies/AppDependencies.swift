//
//  AppDependencies.swift
//  Nearby
//
//  Created by Suman Gandhi on 01/09/25.
//

import Foundation

final class AppDependencies {
    // Services
    let geoService: GeocodingServiceProtocol
    let weatherService: WeatherServiceProtocol
    
    // Repositories
    let venueRepository: VenueRepositoryProtocol
    let weatherRepository: WeatherRepositoryProtocol
    
    // UseCases
    let venueUseCase: VenueUseCaseProtocol
    let weatherUseCase: WeatherUseCaseProtocol

    
    init(
        geoService: GeocodingServiceProtocol = GeocodingService(),
        weatherService: WeatherServiceProtocol = WeatherService()
    ) {
        self.geoService = geoService
        self.weatherService = weatherService
        
        self.venueRepository = VenueRepository(geoService: geoService)
        self.venueUseCase = VenueUseCase(repository: venueRepository)
        
        self.weatherRepository = WeatherRepository(service: weatherService, geoService: geoService)
        self.weatherUseCase = WeatherUseCase(repository: weatherRepository)
    }
}
