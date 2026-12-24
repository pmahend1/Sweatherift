//
//  WeatherAlertInfo.swift
//  Sweatherift
//

import Foundation

struct WeatherAlertInfo: Hashable, Sendable {
   let summary: String
   let source: String
   let region: String?
   let detailsURL: URL
}
