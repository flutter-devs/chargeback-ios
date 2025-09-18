//
//  Formatters.swift
//  figma
//
//  Created by govind mishra on 16/09/25.
//

import Foundation

struct Formatters {
    // MARK: - Currency Formatter
    static let currency: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        return formatter
    }()
    
    // MARK: - Date Formatter
    static let dateDisplay: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter
    }()
    
    static let dateInput: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/dd/yyyy"
        return formatter
    }()
    
    // MARK: - Card Number Formatter
    static func formatCardNumber(_ number: String) -> String {
        let cleanNumber = number.replacingOccurrences(of: " ", with: "")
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
    
    // MARK: - Phone Number Formatter
    static func formatPhoneNumber(_ number: String) -> String {
        let cleanNumber = number.replacingOccurrences(of: " ", with: "")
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
    
    // MARK: - File Size Formatter
    static func formatFileSize(_ bytes: Int64) -> String {
        let formatter = ByteCountFormatter()
        formatter.allowedUnits = [.useKB, .useMB, .useGB]
        formatter.countStyle = .file
        return formatter.string(fromByteCount: bytes)
    }
    
    // MARK: - Validation Helpers
    static func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
    
    static func isValidPhoneNumber(_ phone: String) -> Bool {
        let cleanPhone = phone.replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "-", with: "")
            .replacingOccurrences(of: "(", with: "")
            .replacingOccurrences(of: ")", with: "")
            .replacingOccurrences(of: "+", with: "")
        
        return cleanPhone.count >= 10 && cleanPhone.allSatisfy { $0.isNumber }
    }
    
    static func isValidCardNumber(_ cardNumber: String) -> Bool {
        let cleanNumber = cardNumber.replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "-", with: "")
        
        return cleanNumber.count >= 13 && 
               cleanNumber.count <= 19 && 
               cleanNumber.allSatisfy { $0.isNumber }
    }
    
    static func isValidAmount(_ amount: String) -> Bool {
        let cleanAmount = amount.replacingOccurrences(of: "$", with: "")
            .replacingOccurrences(of: ",", with: "")
        
        guard let _ = Double(cleanAmount) else { return false }
        return Double(cleanAmount)! > 0
    }
}
