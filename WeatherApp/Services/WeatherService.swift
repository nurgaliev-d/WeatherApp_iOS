//
//  WeatherService.swift
//  WeatherApp
//
//  Created by Диас Нургалиев on 10.04.2025.
//

import Foundation

class WeatherService {
    
    func fetchCurrentWeather() async throws -> CurrentWeather {
        try await Task.sleep(nanoseconds: 1_000_000_000)
        return CurrentWeather(temperature: 22.0, description: "Sunny")
    }

    func fetchForecast() async throws -> [Forecast] {
        try await Task.sleep(nanoseconds: 1_000_000_000)
        return [
            Forecast(date: "2025-04-10", high: 24.0, low: 16.0, summary: "Clear skies all day"),
            Forecast(date: "2025-04-11", high: 22.0, low: 14.0, summary: "Partly cloudy"),
            Forecast(date: "2025-04-12", high: 20.0, low: 12.0, summary: "Chance of rain")
        ]
    }

    func fetchAirQuality() async throws -> AirQuality {
        try await Task.sleep(nanoseconds: 800_000_000)
        return AirQuality(index: 42, status: "Good")
    }

    func fetchWeatherAlerts() async throws -> [WeatherAlert] {
        try await Task.sleep(nanoseconds: 1_500_000_000)
        return [
            WeatherAlert(title: "Wind Warning", description: "Strong gusts expected")
        ]
    }
}
