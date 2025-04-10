//
//  WeatherSection.swift
//  WeatherApp
//
//  Created by Диас Нургалиев on 10.04.2025.
//

import SwiftUI

struct WeatherSection<Data, Content: View>: View {
    let state: LoadingState<Data>
    let title: String
    let content: (Data) -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.title2)
                .bold()

            switch state {
            case .idle, .loading:
                ProgressView("Loading...")
            case .success(let data):
                content(data)
            case .failure(let error):
                Text("Error: \(error.localizedDescription)")
                    .foregroundColor(.red)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 2)
    }
}
