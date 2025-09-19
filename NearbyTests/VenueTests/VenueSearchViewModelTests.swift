//
//  VenueSearchViewModelTests.swift
//  Nearby
//
//  Created by Suman Gandhi on 11/09/25.
//

import XCTest
@testable import Nearby

@MainActor
final class VenueSearchViewModelTests: XCTestCase {
    var viewModel: VenueSearchViewModel!
    var mockUseCase: MockVenueUseCase!
    
    override func setUp() {
        super.setUp()
        mockUseCase = MockVenueUseCase()
        viewModel = VenueSearchViewModel(useCase: mockUseCase)
    }
    
    override func tearDown() {
        viewModel = nil
        mockUseCase = nil
        super.tearDown()
    }
    
    func test_fetchSuggestions_success() async {
        mockUseCase.mockSuggestions = [.mockDelhi()]
        viewModel.city = "Del"
        
        await viewModel.fetchSuggestions()
        
        XCTAssertEqual(viewModel.suggestions.count, 1)
        XCTAssertEqual(viewModel.suggestions.first?.name, "Delhi")
    }
    
    func test_fetchSuggestions_emptyCity_clearsSuggestions() async {
        viewModel.city = ""
        await viewModel.fetchSuggestions()
        XCTAssertTrue(viewModel.suggestions.isEmpty)
    }
    
    func test_searchNearbyVenues_success() async {
        mockUseCase.mockVenues = [.mockCafe()]
        
        await viewModel.selectSuggestion(keyword: "Cafe", around: .init(latitude: 0, longitude: 0))
        
        XCTAssertEqual(viewModel.venues.count, 1)
        XCTAssertEqual(viewModel.venues.first?.name, "Cafe Test")
    }
}
