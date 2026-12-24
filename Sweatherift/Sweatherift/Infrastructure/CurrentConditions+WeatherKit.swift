//
//  CurrentConditions+WeatherKit.swift
//  Sweatherift
//

import WeatherKit

extension CurrentConditions {
   init(_ weather: CurrentWeather) {
      self.init(date: weather.date,
                conditionDescription: weather.condition.description,
                symbolName: weather.symbolName,
                temperature: weather.temperature,
                feelsLike: weather.apparentTemperature,
                dewPoint: weather.dewPoint,
                humidity: weather.humidity,
                cloudCover: weather.cloudCover,
                pressure: weather.pressure,
                wind: WindReading(speed: weather.wind.speed,
                                  gust: weather.wind.gust,
                                  direction: weather.wind.direction))
   }
}
