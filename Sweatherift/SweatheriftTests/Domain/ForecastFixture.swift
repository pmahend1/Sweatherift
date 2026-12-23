//
//  ForecastFixture.swift
//  SweatheriftTests
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation
@testable import Sweatherift

enum ForecastFixture {
   static let newYork = TimeZone(identifier: "America/New_York")!

   static func date(day: Int = 1, hour: Int, minute: Int = 0, in timeZone: TimeZone = newYork) -> Date {
      var calendar = Calendar(identifier: .gregorian)
      calendar.timeZone = timeZone
      return calendar.date(from: DateComponents(year: 2026, month: 7, day: day, hour: hour, minute: minute))!
   }

   static func hour(_ date: Date, dewPoint: Double = 10, feelsLike: Double = 22) -> HourForecast {
      HourForecast(date: date,
                   symbolName: "sun.max",
                   temperature: Measurement(value: feelsLike, unit: .celsius),
                   feelsLike: Measurement(value: feelsLike, unit: .celsius),
                   dewPoint: Measurement(value: dewPoint, unit: .celsius),
                   precipitationChance: 0)
   }

   static func conditions(temperature: Double, dewPoint: Double = 10) -> CurrentConditions {
      CurrentConditions(date: date(hour: 12),
                        conditionDescription: "Clear",
                        symbolName: "sun.max",
                        temperature: Measurement(value: temperature, unit: .celsius),
                        feelsLike: Measurement(value: temperature, unit: .celsius),
                        dewPoint: Measurement(value: dewPoint, unit: .celsius),
                        humidity: 0.5,
                        cloudCover: 0,
                        pressure: Measurement(value: 1013, unit: .hectopascals),
                        wind: WindReading(speed: Measurement(value: 2, unit: .metersPerSecond),
                                          gust: nil,
                                          direction: Measurement(value: 90, unit: .degrees)))
   }

   static func snapshot(hours: [HourForecast],
                        alerts: [WeatherAlertInfo] = [],
                        timeZone: TimeZone = newYork) -> WeatherSnapshot {
      WeatherSnapshot(current: conditions(temperature: 22),
                      hours: hours,
                      days: [],
                      rainNextHour: nil,
                      alerts: alerts,
                      timeZone: timeZone,
                      expirationDate: date(hour: 13))
   }
}
