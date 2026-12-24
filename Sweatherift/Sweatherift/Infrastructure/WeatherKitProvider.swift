//
//  WeatherKitProvider.swift
//  Sweatherift
//

import CoreLocation
import Foundation
import WeatherKit

struct WeatherKitProvider: WeatherProviding {
   // MARK: - Properties

   private static let forecastLength: TimeInterval = 10 * 24 * 60 * 60
   private static let rainWindow: TimeInterval = 60 * 60

   // MARK: - Methods

   func weather(for city: City) async throws -> WeatherSnapshot {
      let now = Date.now
      let location = CLLocation(latitude: city.latitude, longitude: city.longitude)

      // The plain `.hourly` query can stop after about a day, so the range is explicit.
      let hourlyQuery = WeatherQuery<Forecast<HourWeather>>.hourly(startDate: now,
                                                                   endDate: now.addingTimeInterval(Self.forecastLength))
      let (current, minutes, hours, days, alerts) = try await WeatherService.shared.weather(for: location,
                                                                                            including: .current,
                                                                                            .minute,
                                                                                            hourlyQuery,
                                                                                            .daily,
                                                                                            .alerts)

      return WeatherSnapshot(current: CurrentConditions(current),
                             hours: hours.map(HourForecast.init),
                             days: days.map(DayForecast.init),
                             rainNextHour: minutes?
                                .filter { $0.date < now.addingTimeInterval(Self.rainWindow) }
                                .map(RainMinute.init),
                             alerts: (alerts ?? []).map(WeatherAlertInfo.init),
                             timeZone: city.timeZone,
                             expirationDate: min(current.metadata.expirationDate,
                                                 hours.metadata.expirationDate,
                                                 days.metadata.expirationDate))
   }
}
