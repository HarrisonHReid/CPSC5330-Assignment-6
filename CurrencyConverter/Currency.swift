//
//  Currency.swift
//  CurrencyConverter
//
//  Created by Britt.Reid on 2026-02-12.
//

import Foundation

struct Currency {
    static let eurRate = 0.92
    static let gbpRate = 0.78
    static let jpyRate = 149.50
    static let cadRate = 1.35
    
    static func convert(amount: Int, rate: Double) -> Double {
        return Double(amount) * rate
    }
}
