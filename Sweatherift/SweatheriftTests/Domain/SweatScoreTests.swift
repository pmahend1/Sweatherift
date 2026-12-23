//
//  SweatScoreTests.swift
//  SweatheriftTests
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation
@testable import Sweatherift
import Testing

struct SweatScoreTests {
   private func score(dewPoint: Double, feelsLike: Double) -> SweatScore {
      SweatScore(dewPoint: Measurement(value: dewPoint, unit: .celsius),
                 feelsLike: Measurement(value: feelsLike, unit: .celsius))
   }

   @Test(arguments: [
      (10.0, 22.0, 0),
      (-15.0, -20.0, 0),
      (24.0, 22.0, 6),
      (10.0, 38.0, 4),
      (17.0, 30.0, 5),
      (24.0, 38.0, 10),
      (35.0, 55.0, 10),
   ])
   func scoresDewPointAndFeelsLike(dewPoint: Double, feelsLike: Double, expected: Int) {
      #expect(score(dewPoint: dewPoint, feelsLike: feelsLike).value == expected)
   }

   @Test func givesTheSameScoreInFahrenheit() {
      let fahrenheit = SweatScore(dewPoint: Measurement(value: 75.2, unit: .fahrenheit),
                                  feelsLike: Measurement(value: 100.4, unit: .fahrenheit))
      #expect(fahrenheit.value == 10)
   }

   @Test func ranksHoursThatRoundToTheSameValue() {
      let lower = score(dewPoint: 17.0, feelsLike: 30)
      let higher = score(dewPoint: 17.5, feelsLike: 30)
      #expect(lower.value == higher.value)
      #expect(lower < higher)
   }

   @Test(arguments: [
      (0, SweatLevel.dry), (1, .dry),
      (2, .comfortable), (3, .comfortable),
      (4, .clammy), (5, .clammy),
      (6, .sticky), (7, .sticky),
      (8, .swampy), (9, .swampy),
      (10, .sweatpocalyptic),
   ])
   func mapsScoresToLevels(score: Int, expected: SweatLevel) {
      #expect(SweatLevel(score: score) == expected)
   }
}
