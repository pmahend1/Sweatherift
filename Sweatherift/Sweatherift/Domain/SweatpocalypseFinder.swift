//
//  SweatpocalypseFinder.swift
//  Sweatherift
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation

enum SweatpocalypseFinder {
   // MARK: - Properties

   private static let forecastLength: TimeInterval = 10 * 24 * 60 * 60
   private static let minimumScore = 6

   // MARK: - Methods

   /// Returns `nil` during a weather alert, so the joke never sits next to a real warning.
   static func find(in snapshot: WeatherSnapshot, now: Date) -> SweatpocalypseForecast? {
      guard snapshot.alerts.isEmpty else {
         return nil
      }

      let upcomingHours = snapshot.hours
         .filter { $0.endDate > now && $0.date < now.addingTimeInterval(forecastLength) }
         .sorted { $0.date < $1.date }

      guard var sweatiestHour = upcomingHours.first else {
         return nil
      }
      for hour in upcomingHours where hour.sweatScore > sweatiestHour.sweatScore {
         sweatiestHour = hour
      }

      return sweatiestHour.sweatScore.value >= minimumScore ? .scheduled(sweatiestHour) : .postponed(sweatiestHour)
   }
}
