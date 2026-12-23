//
//  SweatLevel.swift
//  Sweatherift
//
//  Created by Prateek Mahendrakar on 12/23/26.
//

import Foundation

enum SweatLevel: CaseIterable, Sendable {
   case dry
   case comfortable
   case clammy
   case sticky
   case swampy
   case sweatpocalyptic

   init(score: Int) {
      switch score {
         case ...1:
            self = .dry
         case 2...3:
            self = .comfortable
         case 4...5:
            self = .clammy
         case 6...7:
            self = .sticky
         case 8...9:
            self = .swampy
         default:
            self = .sweatpocalyptic
      }
   }
}
