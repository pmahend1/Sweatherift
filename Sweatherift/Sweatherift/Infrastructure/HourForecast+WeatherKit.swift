//
//  HourForecast+WeatherKit.swift
//  Sweatherift
//

import WeatherKit

extension HourForecast {
   init(_ hour: HourWeather) {
      self.init(date: hour.date,
                symbolName: hour.symbolName,
                temperature: hour.temperature,
                feelsLike: hour.apparentTemperature,
                dewPoint: hour.dewPoint,
                precipitationChance: hour.precipitationChance)
   }
}
