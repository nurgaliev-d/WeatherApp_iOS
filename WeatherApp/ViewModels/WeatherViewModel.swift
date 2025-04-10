//
//  WeatherViewModel.swift
//  WeatherApp
//
//  Created by Диас Нургалиев on 10.04.2025.
//
import SwiftUI

@MainActor
class WeatherViewModel: ObservableObject {
    @Published var currentWeatherState: LoadingState<CurrentWeather> = .idle
    @Published var forecastState: LoadingState<[Forecast]> = .idle
    @Published var airQualityState: LoadingState<AirQuality> = .idle
    @Published var alertsState: LoadingState<[WeatherAlert]> = .idle

    private let service = WeatherService()

    func loadWeather() {
        currentWeatherState = .loading
        forecastState = .loading
        airQualityState = .loading
        alertsState = .loading

        Task {
            await withTaskGroup(of: Void.self) { group in
                group.addTask {
                    do {
                        let current = try await self.service.fetchCurrentWeather()
                        await MainActor.run {
                            self.currentWeatherState = .success(current)
                        }
                    } catch {
                        await MainActor.run {
                            self.currentWeatherState = .failure(error)
                        }
                    }
                }

                group.addTask {
                    do {
                        let forecast = try await self.service.fetchForecast()
                        await MainActor.run {
                            self.forecastState = .success(forecast)
                        }
                    } catch {
                        await MainActor.run {
                            self.forecastState = .failure(error)
                        }
                    }
                }

                group.addTask {
                    do {
                        let air = try await self.service.fetchAirQuality()
                        await MainActor.run {
                            self.airQualityState = .success(air)
                        }
                    } catch {
                        await MainActor.run {
                            self.airQualityState = .failure(error)
                        }
                    }
                }

                group.addTask {
                    do {
                        let alerts = try await self.service.fetchWeatherAlerts()
                        await MainActor.run {
                            self.alertsState = .success(alerts)
                        }
                    } catch {
                        await MainActor.run {
                            self.alertsState = .failure(error)
                        }
                    }
                }
            }
        }
    }
}
