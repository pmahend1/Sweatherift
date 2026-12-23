//
//  SweatpocalypseForecast.swift
//  Sweatherift
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation

enum SweatpocalypseForecast: Hashable, Sendable {
   case scheduled(HourForecast)
   case postponed(HourForecast)

   var sweatiestHour: HourForecast {
      switch self {
         case let .scheduled(hour), let .postponed(hour):
            return hour
      }
   }
}
