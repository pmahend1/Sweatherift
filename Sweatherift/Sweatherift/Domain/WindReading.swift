//
//  WindReading.swift
//  Sweatherift
//

import Foundation

struct WindReading: Hashable, Sendable {
   let speed: Measurement<UnitSpeed>
   let gust: Measurement<UnitSpeed>?
   let direction: Measurement<UnitAngle>
}
