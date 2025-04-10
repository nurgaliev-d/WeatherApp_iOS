//
//  AirQualityView.swift
//  WeatherApp
//
//  Created by Диас Нургалиев on 10.04.2025.
//

import SwiftUI

struct AirQualityView: View {
    let data: AirQuality

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Air Quality Index: \(data.index)")
                .font(.headline)
            Text("Status: \(data.status)")
                .font(.subheadline)
        }
        .padding()
    }
}
