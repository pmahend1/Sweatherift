//
//  DayForecast.swift
//  Sweatherift
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation

struct DayForecast: Hashable, Sendable {
   let date: Date
   let symbolName: String
   let highTemperature: Measurement<UnitTemperature>
   let lowTemperature: Measurement<UnitTemperature>
   let precipitationChance: Double
}
