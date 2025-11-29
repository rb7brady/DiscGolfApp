//
//  ThrowRecord.swift
//  DiscGolfApp
//
//  Created by Ryan Brady on 11/29/25.
//


import Foundation
import CoreLocation

struct ThrowRecord: Identifiable {
    let id = UUID()
    let distanceMeters: Double
    let distanceFeet: Double
    let timestamp: Date
}