//
//  MapKitCitySearch.swift
//  Sweatherift
//

import Foundation
import MapKit

@MainActor
final class MapKitCitySearch: NSObject, CitySearching {
   // MARK: - Properties

   private static let citiesOnly = MKAddressFilter(including: .locality)

   private let completer = MKLocalSearchCompleter()
   private var completions: [CitySuggestion: MKLocalSearchCompletion] = [:]
   private var pendingSearch: CheckedContinuation<[CitySuggestion], any Error>?

   // MARK: - Init

   override init() {
      super.init()
      completer.delegate = self
      completer.resultTypes = .address
      completer.addressFilter = Self.citiesOnly
   }

   // MARK: - Methods

   func suggestions(for searchText: String) async throws -> [CitySuggestion] {
      finishSearch(with: .failure(CancellationError()))
      completer.cancel()

      let query = searchText.trimmingCharacters(in: .whitespaces)
      guard query.isEmpty == false else {
         return []
      }

      return try await withCheckedThrowingContinuation { continuation in
         pendingSearch = continuation
         // The completer ignores a query equal to its last one, so clear it first.
         completer.queryFragment = ""
         completer.queryFragment = query
      }
   }

   func city(for suggestion: CitySuggestion) async throws -> City {
      let request: MKLocalSearch.Request
      if let completion = completions[suggestion] {
         request = MKLocalSearch.Request(completion: completion)
      } else {
         request = MKLocalSearch.Request()
         request.naturalLanguageQuery = "\(suggestion.title), \(suggestion.subtitle)"
      }
      request.resultTypes = .address
      request.addressFilter = Self.citiesOnly

      let response = try await MKLocalSearch(request: request).start()
      guard let mapItem = response.mapItems.first else {
         throw CitySearchError.cityNotFound
      }

      let placemark = mapItem.placemark
      return City(id: UUID(),
                  name: placemark.locality ?? mapItem.name ?? suggestion.title,
                  region: placemark.administrativeArea,
                  country: placemark.country,
                  latitude: placemark.coordinate.latitude,
                  longitude: placemark.coordinate.longitude,
                  timeZoneIdentifier: (mapItem.timeZone ?? .current).identifier)
   }

   private func finishSearch(with result: Result<[CitySuggestion], any Error>) {
      pendingSearch?.resume(with: result)
      pendingSearch = nil
   }
}

// MARK: - MKLocalSearchCompleterDelegate

extension MapKitCitySearch: @preconcurrency MKLocalSearchCompleterDelegate {
   func completerDidUpdateResults(_ completer: MKLocalSearchCompleter) {
      let results = completer.results.map { completion in
         (CitySuggestion(title: completion.title, subtitle: completion.subtitle), completion)
      }
      completions = Dictionary(results) { first, _ in first }
      finishSearch(with: .success(results.map(\.0)))
   }

   func completer(_: MKLocalSearchCompleter, didFailWithError error: any Error) {
      finishSearch(with: .failure(error))
   }
}
