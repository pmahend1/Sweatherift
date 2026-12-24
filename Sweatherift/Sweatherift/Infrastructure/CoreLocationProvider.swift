//
//  CoreLocationProvider.swift
//  Sweatherift
//

import CoreLocation
import Foundation

@MainActor
final class CoreLocationProvider: NSObject, LocationProviding {
   // MARK: - Properties

   private let manager = CLLocationManager()
   private var waitingRequests: [CheckedContinuation<CLLocation, any Error>] = []

   var access: LocationAccess {
      switch manager.authorizationStatus {
         case .notDetermined:
            return .undecided
         case .authorizedAlways, .authorizedWhenInUse:
            return .allowed
         default:
            return .denied
      }
   }

   // MARK: - Init

   override init() {
      super.init()
      manager.delegate = self
      manager.desiredAccuracy = kCLLocationAccuracyKilometer
   }

   // MARK: - Methods

   func currentCity() async throws -> City {
      let location = try await currentLocation()
      // Weather still works without a place name, so a failed lookup isn't an error.
      let placemark = try? await CLGeocoder().reverseGeocodeLocation(location).first

      return City(id: City.currentLocationID,
                  name: placemark?.locality ?? placemark?.name ?? Localized.myLocation,
                  region: placemark?.administrativeArea,
                  country: placemark?.country,
                  latitude: Self.roundedToAboutOneKilometer(location.coordinate.latitude),
                  longitude: Self.roundedToAboutOneKilometer(location.coordinate.longitude),
                  timeZoneIdentifier: (placemark?.timeZone ?? .current).identifier)
   }

   private func currentLocation() async throws -> CLLocation {
      try await withCheckedThrowingContinuation { continuation in
         waitingRequests.append(continuation)
         continueRequests()
      }
   }

   private func continueRequests() {
      guard waitingRequests.isEmpty == false else {
         return
      }
      switch access {
         case .undecided:
            manager.requestWhenInUseAuthorization()
         case .allowed:
            manager.requestLocation()
         case .denied:
            finishRequests(with: .failure(LocationError.denied))
      }
   }

   private func finishRequests(with result: Result<CLLocation, any Error>) {
      let requests = waitingRequests
      waitingRequests = []
      requests.forEach { $0.resume(with: result) }
   }

   /// Small movements then reuse the cached weather, and the exact position isn't sent to the weather service.
   private static func roundedToAboutOneKilometer(_ degrees: CLLocationDegrees) -> CLLocationDegrees {
      (degrees * 100).rounded() / 100
   }
}

// MARK: - CLLocationManagerDelegate

extension CoreLocationProvider: @preconcurrency CLLocationManagerDelegate {
   func locationManagerDidChangeAuthorization(_: CLLocationManager) {
      guard access != .undecided else {
         return
      }
      continueRequests()
   }

   func locationManager(_: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
      guard let location = locations.last else {
         return
      }
      finishRequests(with: .success(location))
   }

   func locationManager(_: CLLocationManager, didFailWithError _: any Error) {
      finishRequests(with: .failure(access == .denied ? LocationError.denied : LocationError.unavailable))
   }
}
