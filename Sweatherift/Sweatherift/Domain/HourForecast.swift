//
//  HourForecast.swift
//  Sweatherift
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation

struct HourForecast: Hashable, Sendable {
   static let duration: TimeInterval = 60 * 60

   let date: Date
   let symbolName: String
   let temperature: Measurement<UnitTemperature>
   let feelsLike: Measurement<UnitTemperature>
   let dewPoint: Measurement<UnitTemperature>
   let precipitationChance: Double

   var endDate: Date {
      date.addingTimeInterval(Self.duration)
   }

   var sweatScore: SweatScore {
      SweatScore(dewPoint: dewPoint, feelsLike: feelsLike)
   }
}
