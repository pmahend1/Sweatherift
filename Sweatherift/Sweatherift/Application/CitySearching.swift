//
//  CitySearching.swift
//  Sweatherift
//

import Foundation

@MainActor
protocol CitySearching {
   /// Starting a new search cancels the previous one, which then throws `CancellationError`.
   func suggestions(for searchText: String) async throws -> [CitySuggestion]
   func city(for suggestion: CitySuggestion) async throws -> City
}
