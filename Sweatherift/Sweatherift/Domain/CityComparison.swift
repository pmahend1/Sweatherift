//
//  CityComparison.swift
//  Sweatherift
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation

struct CityComparison: Hashable, Sendable {
   // MARK: - Properties

   private static let noticeableDewPointChange = 2.0

   /// Whole degrees in the display unit. Negative when it is cooler here than at home.
   let degreesFromHome: Int
   let mugginess: MugginessRelation

   var temperature: TemperatureRelation {
      if degreesFromHome > 0 {
         return .warmer
      } else if degreesFromHome < 0 {
         return .cooler
      } else {
         return .same
      }
   }

   // MARK: - Init

   init(here: CurrentConditions, home: CurrentConditions, unit: UnitTemperature) {
      // Rounding first keeps the difference consistent with the two temperatures on screen.
      degreesFromHome = Self.wholeDegrees(here.temperature, unit) - Self.wholeDegrees(home.temperature, unit)

      let dewPointChange = here.dewPoint.converted(to: .celsius).value - home.dewPoint.converted(to: .celsius).value
      if dewPointChange >= Self.noticeableDewPointChange {
         mugginess = .muggier
      } else if dewPointChange <= -Self.noticeableDewPointChange {
         mugginess = .drier
      } else {
         mugginess = .similar
      }
   }

   // MARK: - Methods

   private static func wholeDegrees(_ temperature: Measurement<UnitTemperature>, _ unit: UnitTemperature) -> Int {
      Int(temperature.converted(to: unit).value.rounded())
   }
}
