//
//  Double+.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//

import Foundation

extension Double {
    func format() -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 2
        return formatter.string(from: NSNumber(value: self)) ?? "0"
    }

    func currencyString(showSign: Bool = true, currency: String = Strings.Currency.indianRupee) -> String {
        let formatted = abs(self).format()
        if showSign, self < 0 {
            return "-\(currency)\(formatted)"
        } else {
            return "\(currency)\(formatted)"
        }
    }

}
