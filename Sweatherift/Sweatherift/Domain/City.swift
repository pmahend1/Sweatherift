//
//  City.swift
//  Sweatherift
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation

struct City: Codable, Hashable, Identifiable, Sendable {
   let id: UUID
   let name: String
   let region: String?
   let country: String?
   let latitude: Double
   let longitude: Double
   let timeZoneIdentifier: String

   var timeZone: TimeZone {
      TimeZone(identifier: timeZoneIdentifier) ?? .current
   }
}
