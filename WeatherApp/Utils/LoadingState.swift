//
//  LoadingState.swift
//  WeatherApp
//
//  Created by Диас Нургалиев on 10.04.2025.
//

enum LoadingState<T> {
    case idle
    case loading
    case success(T)
    case failure(Error)
}
