//
//  LocationProviding.swift
//  Sweatherift
//

import Foundation

@MainActor
protocol LocationProviding {
   var access: LocationAccess { get }

   /// Asks for permission first if the user hasn't decided yet.
   func currentCity() async throws -> City
}
