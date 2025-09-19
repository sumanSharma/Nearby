//
//  MapViewModelTests.swift
//  Nearby
//
//  Created by Suman Gandhi on 12/9/25.
//

import XCTest
import CoreLocation
@testable import Nearby

// Tests
@MainActor
final class MapViewModelTests: XCTestCase {
    
    var viewModel: MapViewModel!
    var mockUseCase: MockMapUseCase!
    
    override func setUp() {
        super.setUp()
        mockUseCase = MockMapUseCase()
        viewModel = MapViewModel(geoUseCase: mockUseCase)
    }
    
    override func tearDown() {
        viewModel = nil
        mockUseCase = nil
        super.tearDown()
    }
    
    func test_fetchCurrentLocation_success() async {
        let expected = CLLocationCoordinate2D(latitude: 12.34, longitude: 56.78)
        mockUseCase.mockCoordinate = expected
        
        await viewModel.fetchCurrentLocation()
        
        XCTAssertEqual(viewModel.selectedCoordinate?.latitude, expected.latitude)
        XCTAssertNil(viewModel.errorMessage)
    }
    
    func test_fetchCurrentLocation_failure() async {
        mockUseCase.shouldThrow = true
        
        await viewModel.fetchCurrentLocation()
        
        XCTAssertNotNil(viewModel.errorMessage)
        XCTAssertNil(viewModel.selectedCoordinate)
    }
    
    func test_selectSuggestion_updatesState() async {
        let suggestion = GeocodingResponse(name: "Paris", lat: 48.8566, lon: 2.3522)
        
        await viewModel.selectSuggestion(suggestion)
        
        XCTAssertEqual(viewModel.selectedCoordinate?.latitude, suggestion.lat)
        XCTAssertEqual(viewModel.searchQuery, suggestion.name)
    }
    
    func test_searchLocation_success() async {
        let expected = CLLocationCoordinate2D(latitude: 10.0, longitude: 20.0)
        mockUseCase.mockCoordinate = expected
        viewModel.searchQuery = "Berlin"
        
        await viewModel.searchLocation()
        
        XCTAssertEqual(viewModel.selectedCoordinate?.latitude, expected.latitude)
    }
    
    func test_searchLocation_failure() async {
        viewModel.searchQuery = "Invalid"
        mockUseCase.shouldThrow = true
        
        await viewModel.searchLocation()
        
        XCTAssertNotNil(viewModel.errorMessage)
    }
    
    func test_searchLocation_emptyQuery() async {
        viewModel.searchQuery = ""
        
        await viewModel.searchLocation()
        
        XCTAssertNil(viewModel.selectedCoordinate)
    }
    
    func test_fetchSuggestions_success() async {
        viewModel.searchQuery = "Lon"
        let suggestions = [
            GeocodingResponse(name: "London", lat: 51.5, lon: -0.12),
            GeocodingResponse(name: "Long Beach", lat: 33.77, lon: -118.19)
        ]
        mockUseCase.mockSuggestions = suggestions
        
        await viewModel.fetchSuggestions()
        
        XCTAssertEqual(viewModel.suggestions.count, 2)
        XCTAssertEqual(viewModel.suggestions.first?.name, "London")
    }
    
    func test_fetchSuggestions_failure() async {
        viewModel.searchQuery = "ErrorCase"
        mockUseCase.shouldThrow = true
        
        await viewModel.fetchSuggestions()
        
        XCTAssertEqual(viewModel.suggestions.count, 0)
    }
    
    func test_fetchSuggestions_emptyQuery() async {
        viewModel.searchQuery = ""
        
        await viewModel.fetchSuggestions()
        
        XCTAssertTrue(viewModel.suggestions.isEmpty)
    }
}
