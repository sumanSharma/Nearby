//
//  MapViewModel.swift
//  Nearby
//
//  Created by Suman Gandhi on 05/09/25.
//

import MapKit
import SwiftData

@MainActor
class MapViewModel: ObservableObject {
    @Published var selectedCoordinate: CLLocationCoordinate2D?
    @Published var searchQuery: String = ""
    @Published var errorMessage: String?
    @Published var suggestions: [GeocodingResponse] = []

    private let geoUseCase: MapUseCaseProtocol
    private var context: ModelContext?

    init(geoUseCase: MapUseCaseProtocol, context: ModelContext? = nil) {
        self.geoUseCase = geoUseCase
        self.context = context
    }

    func fetchCurrentLocation() async {
        do {
            selectedCoordinate = try await geoUseCase.getCurrentLocation()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func selectSuggestion(_ suggestion: GeocodingResponse) async {
        await MainActor.run {
            self.selectedCoordinate = CLLocationCoordinate2D(
                latitude: suggestion.lat,
                longitude: suggestion.lon
            )
            self.searchQuery = suggestion.name
        }
    }
    
    func searchLocation() async {
          guard !searchQuery.isEmpty else {
              selectedCoordinate = nil
              return
          }
          do {
              if let coordinate = try await geoUseCase.searchLocation(query: searchQuery) {
                  selectedCoordinate = coordinate
              }
          } catch {
              errorMessage = error.localizedDescription
          }
      }

    // Save the current map region
    func saveMapRegion(_ region: MKCoordinateRegion) {
        guard let context else { return }

        do {
            // Fetch existing regions
            let fetchDescriptor = FetchDescriptor<MapRegionEntity>(sortBy: [])
            let existingRegions = try context.fetch(fetchDescriptor)

            // Delete old regions
            for regionEntity in existingRegions {
                context.delete(regionEntity)
            }

            // Insert new region
            let newRegion = MapRegionEntity(region: region)
            context.insert(newRegion)

            try context.save()
        } catch {
            print("Failed to save map region: \(error)")
        }
    }

    // Load the last saved map region
    func loadMapRegion() -> MKCoordinateRegion? {
        guard let context else { return nil }

        do {
            let fetchDescriptor = FetchDescriptor<MapRegionEntity>(sortBy: [
                .init(\.id, order: .forward)
            ])
            let regions = try context.fetch(fetchDescriptor)
            return regions.last?.toMKCoordinateRegion()
        } catch {
            print("Failed to load map region: \(error)")
            return nil
        }
    }
    
    func fetchSuggestions() async {
        guard !searchQuery.isEmpty else {
            suggestions = []
            return
        }
        do {
            suggestions = try await geoUseCase.searchCities(query: searchQuery)
        } catch {
            suggestions = []
        }
    }
}
