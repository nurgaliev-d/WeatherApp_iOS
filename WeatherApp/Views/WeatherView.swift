//
//  WeatherView.swift
//  WeatherApp
//
//  Created by Диас Нургалиев on 10.04.2025.
//

import SwiftUI

struct WeatherView: View {
    @StateObject var viewModel = WeatherViewModel()

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                gradient: Gradient(colors: [Color.blue.opacity(0.6), Color.white]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {
                    sectionCard {
                        WeatherSection(state: viewModel.currentWeatherState, title: "Current") {
                            CurrentConditionsView(data: $0)
                        }
                    }

                    sectionCard {
                        WeatherSection(state: viewModel.forecastState, title: "Forecast") {
                            ForecastView(data: $0)
                        }
                    }

                    sectionCard {
                        WeatherSection(state: viewModel.airQualityState, title: "Air Quality") {
                            AirQualityView(data: $0)
                        }
                    }

                    sectionCard {
                        WeatherSection(state: viewModel.alertsState, title: "Alerts") {
                            AlertsView(data: $0)
                        }
                    }
                }
                .padding()
            }
        }
        .onAppear {
            viewModel.loadWeather()
        }
        .navigationTitle("Weather Overview")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    viewModel.loadWeather()
                }) {
                    Image(systemName: "arrow.clockwise")
                        .font(.title2)
                        .foregroundColor(.blue)
                }
            }
        }
    }

    // Reusable card style wrapper
    @ViewBuilder
    private func sectionCard<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        content()
            .padding()
            .background(Color.white.opacity(0.9))
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
    }
}
