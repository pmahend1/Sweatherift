//
//  LeastSweatyHoursFinder.swift
//  Sweatherift
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation

enum LeastSweatyHoursFinder {
   // MARK: - Properties

   private static let wakingHours = 6..<22
   private static let windowLength = 3

   // MARK: - Methods

   /// Finds the best stretch of up to three waking hours left today, in the city's own time zone.
   static func find(in snapshot: WeatherSnapshot, now: Date) -> DateInterval? {
      var calendar = Calendar(identifier: .gregorian)
      calendar.timeZone = snapshot.timeZone

      let remainingHours = snapshot.hours
         .filter { hour in
            hour.endDate > now
               && calendar.isDate(hour.date, inSameDayAs: now)
               && wakingHours.contains(calendar.component(.hour, from: hour.date))
         }
         .sorted { $0.date < $1.date }

      let length = min(windowLength, remainingHours.count)
      guard length > 0 else {
         return nil
      }

      // `min` keeps the first of equal elements, so ties go to the earliest window.
      let bestWindow = (0...(remainingHours.count - length))
         .map { Array(remainingHours[$0..<($0 + length)]) }
         .filter(isUnbroken)
         .min { totalPoints($0) < totalPoints($1) }

      guard let start = bestWindow?.first?.date, let end = bestWindow?.last?.endDate else {
         return nil
      }
      return DateInterval(start: start, end: end)
   }

   private static func isUnbroken(_ window: [HourForecast]) -> Bool {
      zip(window, window.dropFirst()).allSatisfy { $0.endDate == $1.date }
   }

   private static func totalPoints(_ window: [HourForecast]) -> Double {
      window.reduce(0) { $0 + $1.sweatScore.points }
   }
}
