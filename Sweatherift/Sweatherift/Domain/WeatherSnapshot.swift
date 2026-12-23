//
//  WeatherSnapshot.swift
//  Sweatherift
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation

struct WeatherSnapshot: Hashable, Sendable {
   // MARK: - Properties

   let current: CurrentConditions
   let hours: [HourForecast]
   let days: [DayForecast]
   /// `nil` where Apple Weather has no minute-by-minute data.
   let rainNextHour: [RainMinute]?
   let alerts: [WeatherAlertInfo]
   let timeZone: TimeZone
   let expirationDate: Date

   // MARK: - Methods

   /// Highest score among the forecast hours on that calendar day, in the city's own time zone.
   func peakSweatScore(on day: Date) -> SweatScore? {
      var calendar = Calendar(identifier: .gregorian)
      calendar.timeZone = timeZone
      return hours
         .filter { calendar.isDate($0.date, inSameDayAs: day) }
         .map(\.sweatScore)
         .max()
   }
}
