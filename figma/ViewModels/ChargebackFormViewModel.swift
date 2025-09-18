//
//  ChargebackFormViewModel.swift
//  figma
//
//  Created by govind mishra on 16/09/25.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class ChargebackFormViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var formModel = ChargebackFormModel()
    @Published var currentStep: FormStep = .transactionDetails
    @Published var isLoading = false
    @Published var showAlert = false
    @Published var alertMessage = ""
    @Published var validationErrors: [String: String] = [:]
    
    // MARK: - Private Properties
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Computed Properties
    var progress: Double {
        return Double(currentStep.rawValue) / Double(FormStep.allCases.count - 1)
    }
    
    var canProceed: Bool {
        switch currentStep {
        case .transactionDetails:
            return !formModel.transactionAmount.isEmpty && 
                   !formModel.merchantName.isEmpty && 
                   !formModel.cardNumber.isEmpty
        case .reasonSelection:
            return true // Always valid as we have a default
        case .description:
            return !formModel.description.isEmpty
        case .documents:
            return true // Optional step
        case .contactInfo:
            return formModel.contactInfo.isValid
        case .review:
            return formModel.isValid
        }
    }
    
    var canGoBack: Bool {
        return currentStep.rawValue > 0
    }
    
    // MARK: - Initialization
    init() {
        setupValidation()
    }
    
    // MARK: - Public Methods
    func nextStep() {
        guard canProceed else { return }
        
        if currentStep.rawValue < FormStep.allCases.count - 1 {
            withAnimation(.easeInOut(duration: 0.3)) {
                currentStep = FormStep(rawValue: currentStep.rawValue + 1) ?? currentStep
            }
        }
    }
    
    func previousStep() {
        guard canGoBack else { return }
        
        withAnimation(.easeInOut(duration: 0.3)) {
            currentStep = FormStep(rawValue: currentStep.rawValue - 1) ?? currentStep
        }
    }
    
    func goToStep(_ step: FormStep) {
        withAnimation(.easeInOut(duration: 0.3)) {
            currentStep = step
        }
    }
    
    func submitForm() {
        guard formModel.isValid else {
            showAlert(message: "Please fill in all required fields")
            return
        }
        
        isLoading = true
        
        // Simulate API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            self?.isLoading = false
            self?.showAlert(message: "Chargeback request submitted successfully!")
        }
    }
    
    func addDocument(_ document: SupportingDocument) {
        formModel.supportingDocuments.append(document)
    }
    
    func removeDocument(at index: Int) {
        guard index < formModel.supportingDocuments.count else { return }
        formModel.supportingDocuments.remove(at: index)
    }
    
    func validateField(_ field: String, value: String) -> String? {
        switch field {
        case "transactionAmount":
            return validateAmount(value)
        case "merchantName":
            return validateMerchantName(value)
        case "cardNumber":
            return validateCardNumber(value)
        case "email":
            return validateEmail(value)
        case "phoneNumber":
            return validatePhoneNumber(value)
        case "description":
            return validateDescription(value)
        default:
            return nil
        }
    }
    
    // MARK: - Private Methods
    private func setupValidation() {
        // Setup real-time validation if needed
    }
    
    private func showAlert(message: String) {
        alertMessage = message
        showAlert = true
    }
    
    // MARK: - Validation Methods
    private func validateAmount(_ amount: String) -> String? {
        guard !amount.isEmpty else { return "Amount is required" }
        
        let cleanAmount = amount.replacingOccurrences(of: "$", with: "")
            .replacingOccurrences(of: ",", with: "")
        
        guard let _ = Double(cleanAmount), Double(cleanAmount)! > 0 else {
            return "Please enter a valid amount"
        }
        
        return nil
    }
    
    private func validateMerchantName(_ name: String) -> String? {
        guard !name.isEmpty else { return "Merchant name is required" }
        guard name.count >= 2 else { return "Merchant name must be at least 2 characters" }
        return nil
    }
    
    private func validateCardNumber(_ cardNumber: String) -> String? {
        guard !cardNumber.isEmpty else { return "Card number is required" }
        
        let cleanNumber = cardNumber.replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "-", with: "")
        
        guard cleanNumber.count >= 13 && cleanNumber.count <= 19 else {
            return "Please enter a valid card number"
        }
        
        guard cleanNumber.allSatisfy({ $0.isNumber }) else {
            return "Card number should contain only digits"
        }
        
        return nil
    }
    
    private func validateEmail(_ email: String) -> String? {
        guard !email.isEmpty else { return "Email is required" }
        
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        
        guard emailPredicate.evaluate(with: email) else {
            return "Please enter a valid email address"
        }
        
        return nil
    }
    
    private func validatePhoneNumber(_ phone: String) -> String? {
        guard !phone.isEmpty else { return "Phone number is required" }
        
        let cleanPhone = phone.replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "-", with: "")
            .replacingOccurrences(of: "(", with: "")
            .replacingOccurrences(of: ")", with: "")
            .replacingOccurrences(of: "+", with: "")
        
        guard cleanPhone.count >= 10 else {
            return "Please enter a valid phone number"
        }
        
        return nil
    }
    
    private func validateDescription(_ description: String) -> String? {
        guard !description.isEmpty else { return "Description is required" }
        guard description.count >= 10 else { return "Description must be at least 10 characters" }
        return nil
    }
}

// MARK: - Form State Extensions
extension ChargebackFormViewModel {
    func resetForm() {
        formModel = ChargebackFormModel()
        currentStep = .transactionDetails
        validationErrors.removeAll()
    }
    
    func updateTransactionAmount(_ amount: String) {
        formModel.transactionAmount = amount
        if let error = validateField("transactionAmount", value: amount) {
            validationErrors["transactionAmount"] = error
        } else {
            validationErrors.removeValue(forKey: "transactionAmount")
        }
    }
    
    func updateMerchantName(_ name: String) {
        formModel.merchantName = name
        if let error = validateField("merchantName", value: name) {
            validationErrors["merchantName"] = error
        } else {
            validationErrors.removeValue(forKey: "merchantName")
        }
    }
    
    func updateCardNumber(_ cardNumber: String) {
        formModel.cardNumber = cardNumber
        if let error = validateField("cardNumber", value: cardNumber) {
            validationErrors["cardNumber"] = error
        } else {
            validationErrors.removeValue(forKey: "cardNumber")
        }
    }
    
    func updateDescription(_ description: String) {
        formModel.description = description
        if let error = validateField("description", value: description) {
            validationErrors["description"] = error
        } else {
            validationErrors.removeValue(forKey: "description")
        }
    }
    
    func updateEmail(_ email: String) {
        formModel.contactInfo.email = email
        if let error = validateField("email", value: email) {
            validationErrors["email"] = error
        } else {
            validationErrors.removeValue(forKey: "email")
        }
    }
    
    func updatePhoneNumber(_ phone: String) {
        formModel.contactInfo.phoneNumber = phone
        if let error = validateField("phoneNumber", value: phone) {
            validationErrors["phoneNumber"] = error
        } else {
            validationErrors.removeValue(forKey: "phoneNumber")
        }
    }
}
