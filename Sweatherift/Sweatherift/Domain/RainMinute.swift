//
//  RainMinute.swift
//  Sweatherift
//

import Foundation

struct RainMinute: Hashable, Sendable {
   let date: Date
   let chance: Double
   let intensity: Measurement<UnitSpeed>
}
