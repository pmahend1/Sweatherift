//
//  WeatherAlertInfo+WeatherKit.swift
//  Sweatherift
//

import WeatherKit

extension WeatherAlertInfo {
   init(_ alert: WeatherAlert) {
      self.init(summary: alert.summary,
                source: alert.source,
                region: alert.region,
                detailsURL: alert.detailsURL)
   }
}
