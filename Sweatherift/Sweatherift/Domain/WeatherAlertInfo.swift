//
//  WeatherAlertInfo.swift
//  Sweatherift
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation

struct WeatherAlertInfo: Hashable, Sendable {
   let summary: String
   let source: String
   let region: String?
   let detailsURL: URL
}
