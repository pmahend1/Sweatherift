//
//  AppGroupCityStore.swift
//  Sweatherift
//

import Foundation

struct AppGroupCityStore: CityStoring {
   // MARK: - Properties

   static let appGroupID = "group.com.PrateekMahendrakar.Sweatherift"
   private static let savedCitiesKey = "savedCities"

   private let suiteName: String

   // MARK: - Init

   init(suiteName: String = appGroupID) {
      self.suiteName = suiteName
   }

   // MARK: - Methods

   func load() throws -> SavedCities {
      guard let data = try defaults().data(forKey: Self.savedCitiesKey) else {
         return SavedCities()
      }
      return try JSONDecoder().decode(SavedCities.self, from: data)
   }

   func save(_ savedCities: SavedCities) throws {
      let data = try JSONEncoder().encode(savedCities)
      try defaults().set(data, forKey: Self.savedCitiesKey)
   }

   private func defaults() throws -> UserDefaults {
      guard let defaults = UserDefaults(suiteName: suiteName) else {
         throw CityStoreError.storageUnavailable
      }
      return defaults
   }
}
