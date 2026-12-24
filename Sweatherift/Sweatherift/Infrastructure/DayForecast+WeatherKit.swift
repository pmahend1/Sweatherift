//
//  DayForecast+WeatherKit.swift
//  Sweatherift
//

import WeatherKit

extension DayForecast {
   init(_ day: DayWeather) {
      self.init(date: day.date,
                symbolName: day.symbolName,
                highTemperature: day.highTemperature,
                lowTemperature: day.lowTemperature,
                precipitationChance: day.precipitationChance)
   }
}
