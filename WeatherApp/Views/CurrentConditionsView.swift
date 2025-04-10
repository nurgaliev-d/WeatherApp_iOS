//
//  CurrentConditionsView.swift
//  WeatherApp
//
//  Created by Диас Нургалиев on 10.04.2025.
//

import SwiftUI

struct CurrentConditionsView: View {
    let data: CurrentWeather

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Temperature: \(String(format: "%.1f", data.temperature))°C")
                .font(.headline)
            Text("Condition: \(data.description)")
                .font(.subheadline)
        }
        .padding()
    }
}
