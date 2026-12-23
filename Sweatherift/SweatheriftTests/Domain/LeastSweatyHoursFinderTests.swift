//
//  LeastSweatyHoursFinderTests.swift
//  SweatheriftTests
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation
@testable import Sweatherift
import Testing

struct LeastSweatyHoursFinderTests {
   private func day(dewPoints: [Int: Double] = [:], timeZone: TimeZone = ForecastFixture.newYork) -> [HourForecast] {
      (0..<24).map { hour in
         ForecastFixture.hour(ForecastFixture.date(hour: hour, in: timeZone), dewPoint: dewPoints[hour] ?? 20)
      }
   }

   @Test func picksTheLowestThreeHours() {
      let snapshot = ForecastFixture.snapshot(hours: day(dewPoints: [17: 12, 18: 11, 19: 12]))
      let window = LeastSweatyHoursFinder.find(in: snapshot, now: ForecastFixture.date(hour: 9))
      #expect(window == DateInterval(start: ForecastFixture.date(hour: 17), end: ForecastFixture.date(hour: 20)))
   }

   @Test func ignoresHoursWhenPeopleAreAsleep() {
      let snapshot = ForecastFixture.snapshot(hours: day(dewPoints: [2: 0, 3: 0, 4: 0, 23: 0]))
      let window = LeastSweatyHoursFinder.find(in: snapshot, now: ForecastFixture.date(hour: 0))
      #expect(window?.start == ForecastFixture.date(hour: 6))
   }

   @Test func includesTheHourInProgressButNotEarlierOnes() {
      let snapshot = ForecastFixture.snapshot(hours: day(dewPoints: [8: 0, 9: 0, 10: 11]))
      let window = LeastSweatyHoursFinder.find(in: snapshot, now: ForecastFixture.date(hour: 10, minute: 30))
      #expect(window?.start == ForecastFixture.date(hour: 10))
   }

   @Test func shortensTheWindowLateInTheEvening() {
      let snapshot = ForecastFixture.snapshot(hours: day())
      let window = LeastSweatyHoursFinder.find(in: snapshot, now: ForecastFixture.date(hour: 20))
      #expect(window == DateInterval(start: ForecastFixture.date(hour: 20), end: ForecastFixture.date(hour: 22)))
   }

   @Test func findsNothingAfterWakingHoursOrWithoutData() {
      let late = ForecastFixture.date(hour: 22)
      #expect(LeastSweatyHoursFinder.find(in: ForecastFixture.snapshot(hours: day()), now: late) == nil)
      #expect(LeastSweatyHoursFinder.find(in: ForecastFixture.snapshot(hours: []), now: late) == nil)
   }

   @Test func skipsWindowsWithMissingHours() {
      let hours = day(dewPoints: [12: 0, 14: 0]).filter { $0.date != ForecastFixture.date(hour: 13) }
      let window = LeastSweatyHoursFinder.find(in: ForecastFixture.snapshot(hours: hours),
                                               now: ForecastFixture.date(hour: 9))
      #expect(window == DateInterval(start: ForecastFixture.date(hour: 10), end: ForecastFixture.date(hour: 13)))
   }

   @Test func usesTheTimeZoneOfTheCity() {
      let kolkata = TimeZone(identifier: "Asia/Kolkata")!
      let snapshot = ForecastFixture.snapshot(hours: day(timeZone: kolkata), timeZone: kolkata)
      let window = LeastSweatyHoursFinder.find(in: snapshot, now: ForecastFixture.date(hour: 1, in: kolkata))
      #expect(window?.start == ForecastFixture.date(hour: 6, in: kolkata))
   }
}
