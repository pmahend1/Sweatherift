//
//  RainMinute.swift
//  Sweatherift
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation

struct RainMinute: Hashable, Sendable {
   let date: Date
   let chance: Double
   let intensity: Measurement<UnitSpeed>
}
