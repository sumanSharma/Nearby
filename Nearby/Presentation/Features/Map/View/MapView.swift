//
//  MapView.swift
//  Nearby
//
//  Created by Suman Gandhi on 05/09/25.
//

import MapKit
import SwiftUI
import SwiftData

struct MapView: View {
    @Environment(\.modelContext) private var context
    @StateObject private var locationManager = LocationManager()
    @StateObject private var viewModel: MapViewModel
    
    @State private var region: MKCoordinateRegion?
    @State private var cameraPosition: MapCameraPosition = .automatic
    
    // Initialize model context and usecase
    init(viewModel: MapViewModel? = nil, context: ModelContext) {
        _viewModel = StateObject(
            wrappedValue: viewModel ?? MapViewModel(
                geoUseCase: MapUseCase(),
                context: context
            )
        )
    }

    var body: some View {
        ZStack(alignment: .top) {
            
            mapView
            
            VStack(spacing: 12) {
                searchField
                if !viewModel.suggestions.isEmpty {
                    suggestionsList
                }
            }
            .padding(.top, 16)
            .padding(.horizontal)
            
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    recenterButton
                }
                .padding(.trailing, 16)
                .padding(.bottom, 16)
            }
        }
        .navigationTitle("Nearby Location")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private var searchField: some View {
        TextField(Constants.GeneralMessage.enterCity, text: $viewModel.searchQuery)
            .textFieldStyle(.roundedBorder)
            .onChange(of: viewModel.searchQuery) { _, newValue in
                Task {
                    try? await Task.sleep(nanoseconds: 300_000_000)
                    if newValue == viewModel.searchQuery {
                        await viewModel.fetchSuggestions()
                    }
                }
            }
    }

    private var suggestionsList: some View {
        ScrollView {
            VStack(spacing: 8) {
                ForEach(viewModel.suggestions) { suggestion in
                    suggestionButton(for: suggestion)
                }
            }
        }
        .frame(maxHeight: 200)
    }

    private func suggestionButton(for suggestion: GeocodingResponse) -> some View {
        Button {
            Task {
                await viewModel.selectSuggestion(suggestion)
                let newRegion = MKCoordinateRegion(
                    center: CLLocationCoordinate2D(latitude: suggestion.lat, longitude: suggestion.lon),
                    span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                )
                region = newRegion
                cameraPosition = .region(newRegion)

                // Recenter map to suggestion
                withAnimation {
                    region = MKCoordinateRegion(
                        center: viewModel.selectedCoordinate!,
                        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                    )
                }

                viewModel.suggestions = []
            }
        } label: {
            HStack {
                Image(systemName: "mappin.and.ellipse")
                Text("\(suggestion.name), \(suggestion.state ?? ""), \(suggestion.country ?? "")")
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color(.systemGray6))
            .cornerRadius(10)
        }
    }
    
    // MapView
    private var mapView: some View {
        Map(position: $cameraPosition) {
            ForEach(annotationItems, id: \.id) { item in
                Annotation(item.title ?? "Selected", coordinate: item.coordinate) {
                    VStack(spacing: 4) {
                        if !item.isUserLocation {
                            Text(item.title ?? "Selected")
                                .font(.caption2)
                                .padding(6)
                                .background(Color.white)
                                .cornerRadius(6)
                                .shadow(radius: 2)
                        }
                        Image(systemName: item.isUserLocation ? "mappin.circle.fill" : "mappin.and.ellipse")
                            .font(.title)
                            .foregroundColor(item.isUserLocation ? .blue : .red)
                    }
                }
            }
            UserAnnotation()
        }
        .onAppear {
            if let coord = locationManager.location {
                setupInitialRegion(for: coord)
            }
        }
        .onReceive(locationManager.$location.compactMap { $0 }) { loc in
            if viewModel.selectedCoordinate == nil {
                let newRegion = MKCoordinateRegion(
                    center: loc,
                    span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                )
                region = newRegion
                cameraPosition = .region(newRegion)
            }
        }
    }
    
    private var recenterButton: some View {
        Button {
            if let loc = locationManager.location {
                let newRegion = MKCoordinateRegion(
                    center: loc,
                    span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                )
                region = newRegion
                cameraPosition = .region(newRegion)
                viewModel.selectedCoordinate = nil
            }
        } label: {
            Image(systemName: "location.fill")
                .foregroundColor(.white)
                .padding()
                .background(Color.blue)
                .clipShape(Circle())
                .shadow(radius: 4)
        }
    }
    
    private func setupInitialRegion(for coordinate: CLLocationCoordinate2D) {
        if region == nil {
            let saved = viewModel.loadMapRegion()
            let initial = saved ?? MKCoordinateRegion(
                center: coordinate,
                span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
            )
            region = initial
            cameraPosition = .region(initial)
        }
    }
    
    private var annotationItems: [MapAnnotationItem] {
        var items: [MapAnnotationItem] = []
        if let loc = locationManager.location {
            items.append(MapAnnotationItem(coordinate: loc, title: "Current Location", isUserLocation: true))
        }
        if let selected = viewModel.selectedCoordinate {
            items.append(MapAnnotationItem(coordinate: selected, title: viewModel.searchQuery, isUserLocation: false))
        }
        return items
    }
}

// Map Annotation Model
struct MapAnnotationItem: Identifiable {
    let id = UUID()
    var coordinate: CLLocationCoordinate2D
    var title: String?
    var isUserLocation: Bool
}
