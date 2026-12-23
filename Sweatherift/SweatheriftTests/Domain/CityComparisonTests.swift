//
//  CityComparisonTests.swift
//  SweatheriftTests
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation
@testable import Sweatherift
import Testing

struct CityComparisonTests {
   private func compare(here: CurrentConditions,
                        home: CurrentConditions,
                        unit: UnitTemperature = .celsius) -> CityComparison {
      CityComparison(here: here, home: home, unit: unit)
   }

   @Test func reportsWarmerAndMuggier() {
      let comparison = compare(here: ForecastFixture.conditions(temperature: 29, dewPoint: 22),
                               home: ForecastFixture.conditions(temperature: 22, dewPoint: 5))
      #expect(comparison.degreesFromHome == 7)
      #expect(comparison.temperature == .warmer)
      #expect(comparison.mugginess == .muggier)
   }

   @Test func reportsCoolerAndDrier() {
      let comparison = compare(here: ForecastFixture.conditions(temperature: 10, dewPoint: 1),
                               home: ForecastFixture.conditions(temperature: 15, dewPoint: 3))
      #expect(comparison.degreesFromHome == -5)
      #expect(comparison.temperature == .cooler)
      #expect(comparison.mugginess == .drier)
   }

   @Test func treatsSmallChangesAsTheSame() {
      let comparison = compare(here: ForecastFixture.conditions(temperature: 20.2, dewPoint: 11.9),
                               home: ForecastFixture.conditions(temperature: 19.8, dewPoint: 10))
      #expect(comparison.temperature == .same)
      #expect(comparison.mugginess == .similar)
   }

   @Test func convertsTheDifferenceToFahrenheit() {
      let comparison = compare(here: ForecastFixture.conditions(temperature: 30),
                               home: ForecastFixture.conditions(temperature: 20),
                               unit: .fahrenheit)
      #expect(comparison.degreesFromHome == 18)
   }
}
