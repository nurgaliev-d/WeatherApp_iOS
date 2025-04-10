//
//  ForecastView.swift
//  WeatherApp
//
//  Created by Диас Нургалиев on 10.04.2025.
//

import SwiftUI

struct ForecastView: View {
    let data: [Forecast]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForEach(data, id: \.date) { forecast in
                VStack(alignment: .leading, spacing: 4) {
                    Text(forecast.date).bold()
                    Text("High: \(forecast.high)°C | Low: \(forecast.low)°C")
                    Text("Summary: \(forecast.summary)")
                        .foregroundColor(.gray)
                }
            }
        }
        .padding()
    }
}
