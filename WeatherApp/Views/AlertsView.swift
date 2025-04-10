//
//  AlertsView.swift
//  WeatherApp
//
//  Created by Диас Нургалиев on 10.04.2025.
//

import SwiftUI

struct AlertsView: View {
    let data: [WeatherAlert]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForEach(data) { alert in
                VStack(alignment: .leading, spacing: 4) {
                    Text(alert.title)
                        .font(.headline)
                    Text(alert.description)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.vertical, 4)
            }
        }
        .padding()
    }
}
