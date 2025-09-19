//
//  WeatherView.swift
//  Nearby
//
//  Created by Suman Gandhi on 06/09/25.
//

import SwiftUI
import MapKit
import SwiftData

struct WeatherView: View {
    @Environment(\.modelContext) private var context
    @StateObject private var viewModel: WeatherViewModel
    @StateObject private var locationManager = LocationManager()
    @State private var lastFetchedLocation: CLLocationCoordinate2D?=nil
    @State private var hasSavedFirstLocation = false
    @State private var hasFetchedInitialLocation = false
    
    init(dependencies: AppDependencies = AppDependencies()) {
        _viewModel = StateObject(
            wrappedValue: WeatherViewModel(
                geoService: dependencies.geoService,
                weatherUseCase: dependencies.weatherUseCase
            )
        )
    }
    
    var body: some View {
        VStack(spacing: 16) {
            searchField
            suggestionsView
            weatherDisplay
            Spacer()
        }
        .padding()
        .onAppear {
            if(lastFetchedLocation == nil){
                viewModel.loadOfflineWeather(context: context)
            }
        }
        .onReceive(locationManager.$location.compactMap { $0 }) { location in
            if lastFetchedLocation == nil {
                lastFetchedLocation = location
                Task {
                    await viewModel.fetchWeatherForCurrentLocation(location, context: context)
                }
            }
        }
    }
    
    private var searchField: some View {
        TextField(Constants.GeneralMessage.enterCity, text: $viewModel.searchQuery)
            .textFieldStyle(.roundedBorder)
            .padding(.horizontal)
            .onChange(of: viewModel.searchQuery) { _, newValue in
                Task {
                    try? await Task.sleep(nanoseconds: 300_000_000)
                    if newValue == viewModel.searchQuery {
                        await viewModel.fetchSuggestions()
                    }
                }
            }
    }
    
    private var suggestionsView: some View {
        Group {
            if !viewModel.suggestions.isEmpty {
                ScrollView {
                    VStack(spacing: 8) {
                        ForEach(viewModel.suggestions) { suggestion in
                            Button {
                                Task {
                                    await viewModel.selectSuggestion(suggestion, context: context)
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
                    }
                    .padding(.horizontal)
                }
                .frame(maxHeight: 200)
            }
        }
    }
    
    private var weatherDisplay: some View {
        Group {
            if viewModel.isLoading {
                ProgressView()
            } else if let error = viewModel.errorMessage {
                Text("Error: \(error)").foregroundColor(.red)
            } else if !viewModel.city.isEmpty {
                VStack(spacing: 12) {
                    Text(viewModel.city)
                        .font(.title2)
                        .fontWeight(.semibold)
                    if let iconName = viewModel.weatherIcon {
                        Image(systemName: iconName)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 50, height: 50)
                            .foregroundColor(.blue)
                    }
                    weatherDetails
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color(.systemGray6))
                        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
                )
                .padding(.horizontal)
            }
        }
    }
    
    private var weatherDetails: some View {
        VStack(spacing: 6) {
            Text("Temperature: \(viewModel.temperature)").font(.headline)
            Text("Feels like: \(viewModel.feelsLike)").font(.subheadline).foregroundColor(.secondary)
            if let humidity = viewModel.humidity {
                Text("Humidity: \(humidity)%").font(.footnote).foregroundColor(.secondary)
            }
            if let wind = viewModel.windSpeed {
                Text("Wind: \(String(format: "%.1f", wind)) km/h").font(.footnote).foregroundColor(.secondary)
            }
            Text("Condition: \(viewModel.weatherDescription)").font(.footnote).foregroundColor(.secondary)
        }
    }
}
