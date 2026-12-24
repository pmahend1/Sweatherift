//
//  RainMinute+WeatherKit.swift
//  Sweatherift
//

import WeatherKit

extension RainMinute {
   init(_ minute: MinuteWeather) {
      self.init(date: minute.date,
                chance: minute.precipitationChance,
                intensity: minute.precipitationIntensity)
   }
}
