//
//  SweatpocalypseFinderTests.swift
//  SweatheriftTests
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation
@testable import Sweatherift
import Testing

struct SweatpocalypseFinderTests {
   private let now = ForecastFixture.date(hour: 9)

   @Test func schedulesTheSweatiestHour() {
      let peak = ForecastFixture.hour(ForecastFixture.date(day: 4, hour: 15), dewPoint: 24, feelsLike: 36)
      let snapshot = ForecastFixture.snapshot(hours: [
         ForecastFixture.hour(ForecastFixture.date(hour: 12), dewPoint: 20, feelsLike: 30),
         peak,
      ])
      #expect(SweatpocalypseFinder.find(in: snapshot, now: now) == .scheduled(peak))
   }

   @Test func picksTheEarliestOfTiedHours() {
      let earlier = ForecastFixture.hour(ForecastFixture.date(day: 2, hour: 15), dewPoint: 24, feelsLike: 38)
      let later = ForecastFixture.hour(ForecastFixture.date(day: 3, hour: 15), dewPoint: 24, feelsLike: 38)
      let snapshot = ForecastFixture.snapshot(hours: [later, earlier])
      #expect(SweatpocalypseFinder.find(in: snapshot, now: now) == .scheduled(earlier))
   }

   @Test func postponesBelowTheMinimumScore() {
      let mild = ForecastFixture.hour(ForecastFixture.date(hour: 15), dewPoint: 17, feelsLike: 30)
      let snapshot = ForecastFixture.snapshot(hours: [mild])
      #expect(SweatpocalypseFinder.find(in: snapshot, now: now) == .postponed(mild))
   }

   @Test func schedulesAtTheMinimumScore() {
      let sticky = ForecastFixture.hour(ForecastFixture.date(hour: 15), dewPoint: 24, feelsLike: 22)
      let snapshot = ForecastFixture.snapshot(hours: [sticky])
      #expect(SweatpocalypseFinder.find(in: snapshot, now: now) == .scheduled(sticky))
   }

   @Test func ignoresPastHoursAndHoursBeyondTenDays() {
      let past = ForecastFixture.hour(ForecastFixture.date(hour: 7), dewPoint: 24, feelsLike: 38)
      let tooFar = ForecastFixture.hour(ForecastFixture.date(day: 11, hour: 9), dewPoint: 24, feelsLike: 38)
      let mild = ForecastFixture.hour(ForecastFixture.date(hour: 15))
      let snapshot = ForecastFixture.snapshot(hours: [past, mild, tooFar])
      #expect(SweatpocalypseFinder.find(in: snapshot, now: now) == .postponed(mild))
   }

   @Test func staysHiddenDuringAnAlert() {
      let alert = WeatherAlertInfo(summary: "Extreme Heat Warning",
                                   source: "National Weather Service",
                                   region: nil,
                                   detailsURL: URL(string: "https://example.com")!)
      let hot = ForecastFixture.hour(ForecastFixture.date(hour: 15), dewPoint: 24, feelsLike: 38)
      let snapshot = ForecastFixture.snapshot(hours: [hot], alerts: [alert])
      #expect(SweatpocalypseFinder.find(in: snapshot, now: now) == nil)
   }

   @Test func findsNothingInAnEmptyForecast() {
      #expect(SweatpocalypseFinder.find(in: ForecastFixture.snapshot(hours: []), now: now) == nil)
   }
}
