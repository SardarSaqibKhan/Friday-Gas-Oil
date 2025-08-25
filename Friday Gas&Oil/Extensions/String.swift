//
//  String.swift
//  Friday Gas&Oil
//
//  Created by sardar saqib on 05/02/2023.
//

import Foundation
extension String {
    
    func isEmptyOrWhitespace() -> Bool {
        if self.isEmpty {
            return true
        }
        return (self.trimmingCharacters(in: .whitespaces) == "")
    }
}
