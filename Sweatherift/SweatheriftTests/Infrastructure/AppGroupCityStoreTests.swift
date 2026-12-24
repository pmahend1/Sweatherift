//
//  AppGroupCityStoreTests.swift
//  SweatheriftTests
//

import Foundation
@testable import Sweatherift
import Testing

struct AppGroupCityStoreTests {
   @Test func startsEmpty() throws {
      try withTemporaryStore { store, _ in
         let savedCities = try store.load()
         #expect(savedCities == SavedCities())
      }
   }

   @Test func restoresCitiesAndHome() throws {
      try withTemporaryStore { store, suiteName in
         var savedCities = SavedCities()
         savedCities.add(CityFixture.city("Boston", region: "MA"))
         savedCities.setHome(CityFixture.city("Miami", region: "FL"))
         try store.save(savedCities)

         let restoredCities = try AppGroupCityStore(suiteName: suiteName).load()
         #expect(restoredCities == savedCities)
      }
   }

   @Test func unreadableDataIsReportedInsteadOfLookingEmpty() throws {
      try withTemporaryStore { store, suiteName in
         UserDefaults(suiteName: suiteName)?.set(Data("not json".utf8), forKey: "savedCities")

         #expect(throws: DecodingError.self) {
            try store.load()
         }
      }
   }

   private func withTemporaryStore(_ body: (AppGroupCityStore, String) throws -> Void) throws {
      let suiteName = "SweatheriftTests.\(UUID().uuidString)"
      defer { UserDefaults(suiteName: suiteName)?.removePersistentDomain(forName: suiteName) }
      try body(AppGroupCityStore(suiteName: suiteName), suiteName)
   }
}
