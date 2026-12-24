//
//  CachingWeatherProvider.swift
//  Sweatherift
//

import Foundation

actor CachingWeatherProvider: WeatherProviding {
   // MARK: - Properties

   private let source: any WeatherProviding
   private let now: @Sendable () -> Date
   private var snapshots: [City: WeatherSnapshot] = [:]
   private var requestsInProgress: [City: Task<WeatherSnapshot, any Error>] = [:]

   // MARK: - Init

   init(source: any WeatherProviding, now: @escaping @Sendable () -> Date = { .now }) {
      self.source = source
      self.now = now
   }

   // MARK: - Methods

   func weather(for city: City) async throws -> WeatherSnapshot {
      if let snapshot = snapshots[city], snapshot.expirationDate > now() {
         return snapshot
      }
      if let request = requestsInProgress[city] {
         return try await request.value
      }

      let request = Task { try await source.weather(for: city) }
      requestsInProgress[city] = request
      defer { requestsInProgress[city] = nil }

      let snapshot = try await request.value
      removeExpiredSnapshots()
      snapshots[city] = snapshot
      return snapshot
   }

   private func removeExpiredSnapshots() {
      let currentDate = now()
      snapshots = snapshots.filter { $0.value.expirationDate > currentDate }
   }
}
