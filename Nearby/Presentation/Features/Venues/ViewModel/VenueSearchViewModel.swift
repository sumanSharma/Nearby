//
//  VenueSearchViewModel.swift
//  Nearby
//
//  Created by Suman Gandhi on 03/09/25.
//

import Foundation
import MapKit
import SwiftData
import SwiftUI


@MainActor
class VenueSearchViewModel: ObservableObject {
    @Published var venues: [Venue] = []
    @Published var city: String = ""
    @Published var suggestions: [GeocodingResponse] = []
    
    private let useCase: VenueUseCaseProtocol
    
    init(useCase: VenueUseCaseProtocol) {
        self.useCase = useCase
    }
    
    func fetchSuggestions() async {
        guard !city.isEmpty else {
            suggestions = []
            return
        }
        
        do {
            suggestions = try await useCase.fetchSuggestions(query: city)
        } catch {
            suggestions = []
            print("Error fetching suggestions:", error.localizedDescription)
        }
    }
    
    func selectSuggestion(keyword: String, around location: CLLocationCoordinate2D, context: ModelContext? = nil) async {
        do {
            venues = try await useCase.searchVenues(keyword: keyword, location: location, context: context)
        } catch {
            print("Error searching venues:", error.localizedDescription)
        }
    }
    
    func loadOfflineVenues(context: ModelContext) {
        do {
            venues = try useCase.loadOfflineVenues(context: context)
        } catch {
            print("Failed to load offline venues:", error.localizedDescription)
        }
    }
}
