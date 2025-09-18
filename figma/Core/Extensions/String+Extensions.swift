//
//  String+Extensions.swift
//  figma
//
//  Created by govind mishra on 16/09/25.
//

import Foundation

extension String {
    // MARK: - Card Number Formatting
    func formatCardNumber() -> String {
        let cleanNumber = self.replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "-", with: "")
        
        var formatted = ""
        for (index, character) in cleanNumber.enumerated() {
            if index > 0 && index % 4 == 0 {
                formatted += " "
            }
            formatted += String(character)
        }
        
        return formatted
    }
    
    // MARK: - Phone Number Formatting
    func formatPhoneNumber() -> String {
        let cleanNumber = self.replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "-", with: "")
            .replacingOccurrences(of: "(", with: "")
            .replacingOccurrences(of: ")", with: "")
            .replacingOccurrences(of: "+", with: "")
        
        if cleanNumber.count <= 3 {
            return cleanNumber
        } else if cleanNumber.count <= 6 {
            return "(\(cleanNumber.prefix(3))) \(cleanNumber.dropFirst(3))"
        } else {
            return "(\(cleanNumber.prefix(3))) \(cleanNumber.dropFirst(3).prefix(3))-\(cleanNumber.dropFirst(6))"
        }
    }
    
    // MARK: - Currency Formatting
    func formatCurrency() -> String {
        let cleanAmount = self.replacingOccurrences(of: "$", with: "")
            .replacingOccurrences(of: ",", with: "")
        
        guard let amount = Double(cleanAmount) else { return self }
        
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        
        return formatter.string(from: NSNumber(value: amount)) ?? self
    }
    
    // MARK: - Validation Helpers
    var isValidEmail: Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: self)
    }
    
    var isValidPhoneNumber: Bool {
        let cleanPhone = self.replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "-", with: "")
            .replacingOccurrences(of: "(", with: "")
            .replacingOccurrences(of: ")", with: "")
            .replacingOccurrences(of: "+", with: "")
        
        return cleanPhone.count >= 10 && cleanPhone.allSatisfy { $0.isNumber }
    }
    
    var isValidCardNumber: Bool {
        let cleanNumber = self.replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "-", with: "")
        
        return cleanNumber.count >= 13 && 
               cleanNumber.count <= 19 && 
               cleanNumber.allSatisfy { $0.isNumber }
    }
    
    // MARK: - Truncation
    func truncate(to length: Int, trailing: String = "...") -> String {
        if self.count <= length {
            return self
        } else {
            return String(self.prefix(length)) + trailing
        }
    }
    
    // MARK: - Masking
    func maskCardNumber() -> String {
        let cleanNumber = self.replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "-", with: "")
        
        guard cleanNumber.count >= 4 else { return self }
        
        let lastFour = String(cleanNumber.suffix(4))
        let masked = String(repeating: "•", count: cleanNumber.count - 4)
        
        return masked + lastFour
    }
    
    func maskEmail() -> String {
        guard let atIndex = self.firstIndex(of: "@") else { return self }
        
        let username = String(self[..<atIndex])
        let domain = String(self[self.index(after: atIndex)...])
        
        if username.count <= 2 {
            return self
        }
        
        let maskedUsername = String(username.prefix(2)) + String(repeating: "•", count: username.count - 2)
        return maskedUsername + "@" + domain
    }
}
