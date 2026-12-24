//
//  SavedCitiesTests.swift
//  SweatheriftTests
//

import Foundation
@testable import Sweatherift
import Testing

struct SavedCitiesTests {
   @Test func keepsCitiesInTheOrderTheyWereAdded() {
      var savedCities = SavedCities()
      savedCities.add(CityFixture.city("Miami"))
      savedCities.add(CityFixture.city("Boston"))

      #expect(savedCities.cities.map(\.name) == ["Miami", "Boston"])
      #expect(savedCities.homeCity == nil)
   }

   @Test func addingTheSamePlaceTwiceKeepsTheFirst() {
      let first = CityFixture.city("Portland", region: "OR")
      var savedCities = SavedCities()
      savedCities.add(first)
      let returned = savedCities.add(CityFixture.city("Portland", region: "OR"))

      #expect(returned == first)
      #expect(savedCities.cities == [first])
   }

   @Test func citiesSharingANameInDifferentRegionsAreBothKept() {
      var savedCities = SavedCities()
      savedCities.add(CityFixture.city("Portland", region: "OR"))
      savedCities.add(CityFixture.city("Portland", region: "ME"))

      #expect(savedCities.cities.count == 2)
   }

   @Test func settingHomeSavesTheCityIfNeeded() {
      let miami = CityFixture.city("Miami")
      var savedCities = SavedCities()
      savedCities.setHome(miami)

      #expect(savedCities.cities == [miami])
      #expect(savedCities.homeCity == miami)
   }

   @Test func removingTheHomeCityClearsHome() {
      let miami = CityFixture.city("Miami")
      let boston = CityFixture.city("Boston")
      var savedCities = SavedCities()
      savedCities.setHome(miami)
      savedCities.add(boston)
      savedCities.remove(miami)

      #expect(savedCities.cities == [boston])
      #expect(savedCities.homeCity == nil)
      #expect(savedCities.homeCityID == nil)
   }
}
