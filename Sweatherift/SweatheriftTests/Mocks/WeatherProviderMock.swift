//
//  WeatherProviderMock.swift
//  SweatheriftTests
//

import Foundation
@testable import Sweatherift

actor WeatherProviderMock: WeatherProviding {
   private(set) var requestedCities: [City] = []
   private var results: [Result<WeatherSnapshot, any Error>]

   init(results: [Result<WeatherSnapshot, any Error>]) {
      self.results = results
   }

   func weather(for city: City) async throws -> WeatherSnapshot {
      requestedCities.append(city)
      let result = results.count > 1 ? results.removeFirst() : results[0]
      // Gives a second caller the chance to arrive while this request is in progress.
      try await Task.sleep(for: .milliseconds(50))
      return try result.get()
   }
}
