//
//  CityStoring.swift
//  Sweatherift
//

import Foundation

protocol CityStoring: Sendable {
   func load() throws -> SavedCities
   func save(_ savedCities: SavedCities) throws
}
