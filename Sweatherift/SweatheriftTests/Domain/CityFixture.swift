//
//  CityFixture.swift
//  SweatheriftTests
//

import Foundation
@testable import Sweatherift

enum CityFixture {
   static func city(_ name: String, region: String? = nil, country: String = "United States") -> City {
      City(id: UUID(),
           name: name,
           region: region,
           country: country,
           latitude: 25.76,
           longitude: -80.19,
           timeZoneIdentifier: "America/New_York")
   }
}
