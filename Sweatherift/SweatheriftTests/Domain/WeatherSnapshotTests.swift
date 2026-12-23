//
//  WeatherSnapshotTests.swift
//  SweatheriftTests
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation
@testable import Sweatherift
import Testing

struct WeatherSnapshotTests {
   @Test func findsThePeakForEachDayInTheCitysTimeZone() {
      let lateFirstDay = ForecastFixture.hour(ForecastFixture.date(day: 1, hour: 23), dewPoint: 24)
      let earlySecondDay = ForecastFixture.hour(ForecastFixture.date(day: 2, hour: 0), dewPoint: 17)
      let snapshot = ForecastFixture.snapshot(hours: [lateFirstDay, earlySecondDay])

      #expect(snapshot.peakSweatScore(on: ForecastFixture.date(day: 1, hour: 0)) == lateFirstDay.sweatScore)
      #expect(snapshot.peakSweatScore(on: ForecastFixture.date(day: 2, hour: 0)) == earlySecondDay.sweatScore)
      #expect(snapshot.peakSweatScore(on: ForecastFixture.date(day: 3, hour: 0)) == nil)
   }
}
