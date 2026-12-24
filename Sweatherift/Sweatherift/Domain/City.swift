//
//  City.swift
//  Sweatherift
//

import Foundation

struct City: Codable, Hashable, Identifiable, Sendable {
   /// Shared by every reading of the user's position, so its page keeps its place while they move.
   static let currentLocationID = UUID(uuidString: "00000000-0000-0000-0000-000000000001")!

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

   func isSamePlace(as other: City) -> Bool {
      name == other.name && region == other.region && country == other.country
   }
}
