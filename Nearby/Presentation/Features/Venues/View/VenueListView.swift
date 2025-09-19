//
//  VenueListView.swift
//  Nearby
//
//  Created by Suman Gandhi on 03/09/25.
//

import CoreLocation
import MapKit
import SwiftData
import SwiftUI

struct VenueListView: View {
    @Environment(\.modelContext) private var context
    @StateObject private var viewModel: VenueSearchViewModel
    @StateObject private var locationManager = LocationManager()

    @State private var userLocation: CLLocationCoordinate2D? = nil
    @State private var searchQuery: String = "Cafe"
    private let tabBarHeight: CGFloat = 80

    init(dependencies: AppDependencies) {
        _viewModel = StateObject(
            wrappedValue: VenueSearchViewModel(
                useCase: dependencies.venueUseCase
            )
        )
    }

    var body: some View {
        VStack(spacing: 16) {
            searchBar
            suggestionsList
            venuesList
        }
        .padding(.bottom, 10)
        .onReceive(locationManager.$location.compactMap { $0 }) { location in
                    if userLocation == nil {
                        userLocation = location
                        Task {
                            await viewModel.selectSuggestion(
                                keyword: viewModel.city.isEmpty ? searchQuery : viewModel.city,
                                around: location,
                                context: context
                            )
                        }
                    }
                }

        .onAppear {
            if userLocation == nil {
                viewModel.loadOfflineVenues(context: context)
            }
        }
    }

    private var searchBar: some View {
        TextField("Enter city", text: $viewModel.city)
            .textFieldStyle(.roundedBorder)
            .padding(.horizontal)
            .onChange(of: viewModel.city) { oldValue, newValue in
                Task {
                    await viewModel.fetchSuggestions()
                }
            }
    }

    private var suggestionsList: some View {
        Group {
            if !viewModel.suggestions.isEmpty {
                List(viewModel.suggestions, id: \.id) { suggestion in
                    Button {
                        let coordinate = CLLocationCoordinate2D(
                            latitude: suggestion.lat,
                            longitude: suggestion.lon
                        )
                        userLocation = coordinate
                        // Search the venues for selected city from list
                        Task{
                            await viewModel.selectSuggestion(
                                keyword: searchQuery,
                                around: coordinate,
                                context: context
                            )
                            viewModel.suggestions.removeAll()
                        }
                    } label: {
                        VStack(alignment: .leading) {
                            Text(
                                "\(suggestion.name), \(suggestion.state ?? ""), \(suggestion.country ?? "")"
                            )
                            .bold()
                            if let state = suggestion.state {
                                Text(state)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                }
                .frame(maxHeight: 200)
            }
        }
    }

    private var venuesList: some View {
        Group {
            if viewModel.venues.isEmpty {
                Spacer()
                VStack {
                    Image(systemName: "mappin.slash.circle")
                        .font(.system(size: 48))
                        .foregroundColor(.gray)
                    Text("No results found")
                        .foregroundColor(.gray)
                }
                Spacer()
            } else {
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(viewModel.venues) { venue in
                            VenueCard(venue: venue)
                        }
                        Spacer().frame(height: tabBarHeight)
                    }
                    .padding(.horizontal)
                }
            }
        }
    }
}

struct VenueCard: View {
    let venue: Venue
    let cardWidth: CGFloat = UIScreen.main.bounds.width - 32

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(venue.name)
                .font(.headline)
                .foregroundColor(.primary)

            if let address = venue.address, !address.isEmpty {
                HStack(spacing: 4) {
                    Image(systemName: "mappin.and.ellipse")
                        .foregroundColor(.blue)
                    Text(address)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .lineLimit(nil)
                }
            }

            if let phone = venue.phoneNumber, !phone.isEmpty {
                HStack(spacing: 4) {
                    Image(systemName: "phone.fill")
                        .foregroundColor(.green)
                    Text(phone)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .lineLimit(1)
                        .truncationMode(.middle)
                }
            }

            if let url = venue.url {
                HStack(spacing: 4) {
                    Image(systemName: "link")
                        .foregroundColor(.purple)
                    Text(url.absoluteString)
                        .font(.subheadline)
                        .foregroundColor(.blue)
                        .lineLimit(1)
                        .truncationMode(.middle)
                }
            }
        }
        .padding()
        .frame(width: cardWidth, alignment: .leading)
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 1)
        .animation(.easeInOut, value: venue)
    }
}

