//
//  CurrentConditions.swift
//  Sweatherift
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation

struct CurrentConditions: Hashable, Sendable {
   let date: Date
   let conditionDescription: String
   let symbolName: String
   let temperature: Measurement<UnitTemperature>
   let feelsLike: Measurement<UnitTemperature>
   let dewPoint: Measurement<UnitTemperature>
   let humidity: Double
   let cloudCover: Double
   let pressure: Measurement<UnitPressure>
   let wind: WindReading

   var sweatScore: SweatScore {
      SweatScore(dewPoint: dewPoint, feelsLike: feelsLike)
   }
}
