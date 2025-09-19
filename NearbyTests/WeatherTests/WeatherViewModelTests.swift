//
//  WeatherViewModelTests.swift
//  Nearby
//
//  Created by Suman Gandhi on 11/09/25.
//

import XCTest
import CoreLocation
@testable import Nearby

@MainActor
final class WeatherViewModelTests: XCTestCase {
    var viewModel: WeatherViewModel!
    var mockWeatherUseCase: MockWeatherUseCase!
    var mockGeoService: MockGeocodingService!
    
    override func setUp() {
        super.setUp()
        mockWeatherUseCase = MockWeatherUseCase()
        mockGeoService = MockGeocodingService()
        viewModel = WeatherViewModel(geoService: mockGeoService, weatherUseCase: mockWeatherUseCase)
    }
    
    override func tearDown() {
        viewModel = nil
        mockWeatherUseCase = nil
        mockGeoService = nil
        super.tearDown()
    }
    
    func test_fetchSuggestions_success() async {
        mockWeatherUseCase.mockSuggestions = [.mockPune()]
        viewModel.searchQuery = "Pun"

        await viewModel.fetchSuggestions()

        XCTAssertEqual(viewModel.suggestions.count, 1)
        XCTAssertEqual(viewModel.suggestions.first?.name, "Pune")
    }
    
    func test_fetchWeatherForCoordinates_success() async {
        mockWeatherUseCase.mockWeather = .mockClear()
        
        await viewModel.fetchWeatherForCoordinates(lat: 10, lon: 20, context: nil)
        
        XCTAssertEqual(viewModel.temperature, "20.0 °C")
        XCTAssertEqual(viewModel.weatherDescription, "Clear")
        XCTAssertEqual(viewModel.weatherIcon, "sun.max.fill")
    }
    
    func test_loadOfflineWeather_success() {
        mockWeatherUseCase.mockWeather = .mockCloudy()
        
        viewModel.loadOfflineWeather(context: nil)
        
        XCTAssertEqual(viewModel.temperature, "22.0 °C")
        XCTAssertEqual(viewModel.weatherIcon, "cloud.sun.fill")
    }
    
    func test_loadOfflineWeather_failure_setsErrorMessage() {
        mockWeatherUseCase.mockWeather = nil
        
        viewModel.loadOfflineWeather(context: nil)
        
        XCTAssertEqual(viewModel.errorMessage, Constants.ErrorMessages.weatherFetchFailed)
    }
}
