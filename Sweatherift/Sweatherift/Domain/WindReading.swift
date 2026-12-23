//
//  WindReading.swift
//  Sweatherift
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation

struct WindReading: Hashable, Sendable {
   let speed: Measurement<UnitSpeed>
   let gust: Measurement<UnitSpeed>?
   let direction: Measurement<UnitAngle>
}
