//
//  DayForecast.swift
//  Sweatherift
//

import Foundation

struct DayForecast: Hashable, Sendable {
   let date: Date
   let symbolName: String
   let highTemperature: Measurement<UnitTemperature>
   let lowTemperature: Measurement<UnitTemperature>
   let precipitationChance: Double
}
