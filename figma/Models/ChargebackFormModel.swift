//
//  ChargebackFormModel.swift
//  figma
//
//  Created by govind mishra on 16/09/25.
//

import Foundation

// MARK: - Main Form Model
struct ChargebackFormModel {
    var transactionAmount: String = ""
    var transactionDate: Date = Date()
    var merchantName: String = ""
    var cardNumber: String = ""
    var reason: ChargebackReason = .unauthorizedTransaction
    var description: String = ""
    var supportingDocuments: [SupportingDocument] = []
    var contactInfo: ContactInfo = ContactInfo()
    
    var isValid: Bool {
        return !transactionAmount.isEmpty &&
               !merchantName.isEmpty &&
               !cardNumber.isEmpty &&
               !description.isEmpty &&
               contactInfo.isValid
    }
}

// MARK: - Chargeback Reason Enum
enum ChargebackReason: String, CaseIterable, Identifiable {
    case unauthorizedTransaction = "Unauthorized Transaction"
    case duplicateCharge = "Duplicate Charge"
    case productNotReceived = "Product Not Received"
    case productDefective = "Product Defective"
    case subscriptionCancelled = "Subscription Cancelled"
    case other = "Other"
    
    var id: String { rawValue }
    
    var iconName: String {
        switch self {
        case .unauthorizedTransaction:
            return "exclamationmark.triangle"
        case .duplicateCharge:
            return "doc.on.doc"
        case .productNotReceived:
            return "shippingbox"
        case .productDefective:
            return "wrench.and.screwdriver"
        case .subscriptionCancelled:
            return "xmark.circle"
        case .other:
            return "questionmark.circle"
        }
    }
}

// MARK: - Supporting Document Model
struct SupportingDocument: Identifiable {
    let id = UUID()
    var name: String
    var type: DocumentType
    var data: Data?
    var uploadDate: Date = Date()
}

enum DocumentType: String, CaseIterable {
    case receipt = "Receipt"
    case email = "Email Communication"
    case screenshot = "Screenshot"
    case other = "Other"
}

// MARK: - Contact Information Model
struct ContactInfo {
    var email: String = ""
    var phoneNumber: String = ""
    var preferredContactMethod: ContactMethod = .email
    
    var isValid: Bool {
        return !email.isEmpty && email.contains("@") && !phoneNumber.isEmpty
    }
}

enum ContactMethod: String, CaseIterable {
    case email = "Email"
    case phone = "Phone"
    case sms = "SMS"
}

// MARK: - Form Validation States
enum FormValidationState {
    case valid
    case invalid(String)
    case pending
}

// MARK: - Form Step Enum
enum FormStep: Int, CaseIterable {
    case transactionDetails = 0
    case reasonSelection = 1
    case description = 2
    case documents = 3
    case contactInfo = 4
    case review = 5
    
    var title: String {
        switch self {
        case .transactionDetails:
            return "Transaction Details"
        case .reasonSelection:
            return "Reason for Chargeback"
        case .description:
            return "Description"
        case .documents:
            return "Supporting Documents"
        case .contactInfo:
            return "Contact Information"
        case .review:
            return "Review & Submit"
        }
    }
    
    var description: String {
        switch self {
        case .transactionDetails:
            return "Please provide the transaction details"
        case .reasonSelection:
            return "Select the reason for your chargeback"
        case .description:
            return "Provide additional details about your chargeback"
        case .documents:
            return "Upload any supporting documents"
        case .contactInfo:
            return "How would you like us to contact you?"
        case .review:
            return "Review your information before submitting"
        }
    }
}
