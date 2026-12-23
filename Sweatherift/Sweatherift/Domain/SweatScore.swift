//
//  SweatScore.swift
//  Sweatherift
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation

struct SweatScore: Hashable, Comparable, Sendable {
   // MARK: - Properties

   private static let dewPointRange = 10.0...24.0
   private static let feelsLikeRange = 22.0...38.0
   private static let maximumDewPointPoints = 6.0
   private static let maximumFeelsLikePoints = 4.0

   /// Unrounded score, used to rank hours that share the same displayed value.
   let points: Double

   /// The 0-10 score shown to the user.
   var value: Int {
      Int(points.rounded())
   }

   var level: SweatLevel {
      SweatLevel(score: value)
   }

   // MARK: - Init

   init(dewPoint: Measurement<UnitTemperature>, feelsLike: Measurement<UnitTemperature>) {
      let dewPointShare = Self.share(of: dewPoint, in: Self.dewPointRange)
      let feelsLikeShare = Self.share(of: feelsLike, in: Self.feelsLikeRange)
      points = dewPointShare * Self.maximumDewPointPoints + feelsLikeShare * Self.maximumFeelsLikePoints
   }

   // MARK: - Methods

   static func < (lhs: SweatScore, rhs: SweatScore) -> Bool {
      lhs.points < rhs.points
   }

   private static func share(of temperature: Measurement<UnitTemperature>,
                             in celsiusRange: ClosedRange<Double>) -> Double {
      let celsius = temperature.converted(to: .celsius).value
      let span = celsiusRange.upperBound - celsiusRange.lowerBound
      return min(max((celsius - celsiusRange.lowerBound) / span, 0), 1)
   }
}
