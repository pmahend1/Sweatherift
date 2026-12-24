//
//  WeatherProviding.swift
//  Sweatherift
//

import Foundation

protocol WeatherProviding: Sendable {
   func weather(for city: City) async throws -> WeatherSnapshot
}
