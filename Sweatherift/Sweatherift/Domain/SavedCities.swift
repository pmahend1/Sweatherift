//
//  SavedCities.swift
//  Sweatherift
//

import Foundation

struct SavedCities: Codable, Hashable, Sendable {
   // MARK: - Properties

   var cities: [City] = []
   private(set) var homeCityID: City.ID?

   var homeCity: City? {
      cities.first { $0.id == homeCityID }
   }

   // MARK: - Methods

   /// Returns the saved city, which is the existing one when the same place was already on the list.
   @discardableResult
   mutating func add(_ city: City) -> City {
      if let existingCity = cities.first(where: { $0.isSamePlace(as: city) }) {
         return existingCity
      }
      cities.append(city)
      return city
   }

   mutating func remove(_ city: City) {
      cities.removeAll { $0.id == city.id }
      if homeCityID == city.id {
         homeCityID = nil
      }
   }

   mutating func setHome(_ city: City) {
      homeCityID = add(city).id
   }
}
