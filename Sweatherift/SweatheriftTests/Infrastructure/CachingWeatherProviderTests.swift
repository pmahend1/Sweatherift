//
//  CachingWeatherProviderTests.swift
//  SweatheriftTests
//

import Foundation
import os
@testable import Sweatherift
import Testing

struct CachingWeatherProviderTests {
   private let miami = CityFixture.city("Miami")
   private let snapshot = ForecastFixture.snapshot(hours: [])
   private let clock = OSAllocatedUnfairLock(initialState: ForecastFixture.date(hour: 12))

   @Test func reusesWeatherUntilItExpires() async throws {
      let source = WeatherProviderMock(results: [.success(snapshot)])
      let provider = makeProvider(source)

      _ = try await provider.weather(for: miami)
      setClock(to: snapshot.expirationDate.addingTimeInterval(-1))
      _ = try await provider.weather(for: miami)
      #expect(await source.requestedCities.count == 1)

      setClock(to: snapshot.expirationDate)
      _ = try await provider.weather(for: miami)
      #expect(await source.requestedCities.count == 2)
   }

   @Test func cachesEachCitySeparately() async throws {
      let boston = CityFixture.city("Boston")
      let source = WeatherProviderMock(results: [.success(snapshot)])
      let provider = makeProvider(source)

      _ = try await provider.weather(for: miami)
      _ = try await provider.weather(for: boston)
      #expect(await source.requestedCities == [miami, boston])
   }

   @Test func simultaneousCallersShareOneRequest() async throws {
      let source = WeatherProviderMock(results: [.success(snapshot)])
      let provider = makeProvider(source)

      async let first = provider.weather(for: miami)
      async let second = provider.weather(for: miami)
      _ = try await (first, second)
      #expect(await source.requestedCities.count == 1)
   }

   @Test func aFailureIsNotCached() async throws {
      let source = WeatherProviderMock(results: [.failure(URLError(.notConnectedToInternet)), .success(snapshot)])
      let provider = makeProvider(source)

      await #expect(throws: URLError.self) {
         try await provider.weather(for: miami)
      }
      #expect(try await provider.weather(for: miami) == snapshot)
   }

   private func makeProvider(_ source: WeatherProviderMock) -> CachingWeatherProvider {
      CachingWeatherProvider(source: source, now: { [clock] in clock.withLock { $0 } })
   }

   private func setClock(to date: Date) {
      clock.withLock { $0 = date }
   }
}
