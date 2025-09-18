//
//  ContactInfoView.swift
//  figma
//
//  Created by govind mishra on 16/09/25.
//

import SwiftUI

struct ContactInfoView: View {
    @ObservedObject var viewModel: ChargebackFormViewModel
    
    var body: some View {
        VStack(spacing: 24) {
            // Header
            VStack(alignment: .leading, spacing: 8) {
                Text("Contact Information")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                
                Text("How would you like us to contact you about your chargeback?")
                    .font(.body)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            // Form Fields
            VStack(spacing: 20) {
                // Email
                CustomTextField(
                    title: "Email Address *",
                    placeholder: "Enter your email address",
                    text: $viewModel.formModel.contactInfo.email,
                    keyboardType: .emailAddress,
                    hasError: viewModel.validationErrors["email"] != nil,
                    errorMessage: viewModel.validationErrors["email"],
                    onEditingChanged: { value in
                        viewModel.updateEmail(value)
                    }
                )
                
                // Phone Number
                CustomTextField(
                    title: "Phone Number *",
                    placeholder: "Enter your phone number",
                    text: $viewModel.formModel.contactInfo.phoneNumber,
                    keyboardType: .phonePad,
                    hasError: viewModel.validationErrors["phoneNumber"] != nil,
                    errorMessage: viewModel.validationErrors["phoneNumber"],
                    onEditingChanged: { value in
                        viewModel.updatePhoneNumber(value)
                    }
                )
                
                // Preferred Contact Method
                VStack(alignment: .leading, spacing: 8) {
                    Text("Preferred Contact Method")
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    VStack(spacing: 8) {
                        ForEach(ContactMethod.allCases, id: \.self) { method in
                            ContactMethodRow(
                                method: method,
                                isSelected: viewModel.formModel.contactInfo.preferredContactMethod == method,
                                onTap: {
                                    viewModel.formModel.contactInfo.preferredContactMethod = method
                                }
                            )
                        }
                    }
                }
            }
            
            // Information Section
            VStack(alignment: .leading, spacing: 12) {
                Text("What happens next?")
                    .font(.headline)
                    .foregroundColor(.primary)
                
                VStack(alignment: .leading, spacing: 8) {
                    InfoRow(icon: "clock", text: "We'll review your request within 1-2 business days")
                    InfoRow(icon: "envelope", text: "You'll receive updates via your preferred contact method")
                    InfoRow(icon: "checkmark.circle", text: "Most chargebacks are resolved within 30 days")
                }
            }
            .padding()
            .background(Color.secondaryBlue)
            .cornerRadius(12)
            
            Spacer()
        }
        .padding()
        .background(Color.formBackground)
    }
}

struct ContactMethodRow: View {
    let method: ContactMethod
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                Image(systemName: iconName)
                    .foregroundColor(isSelected ? .primaryBlue : .secondary)
                    .frame(width: 20)
                
                Text(method.rawValue)
                    .font(.body)
                    .foregroundColor(isSelected ? .primaryBlue : .primary)
                
                Spacer()
                
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.primaryBlue)
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(isSelected ? Color.primaryBlue.opacity(0.1) : Color(.systemGray6))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(isSelected ? Color.primaryBlue : Color.borderColor, lineWidth: 1)
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private var iconName: String {
        switch method {
        case .email:
            return "envelope"
        case .phone:
            return "phone"
        case .sms:
            return "message"
        }
    }
}

struct InfoRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.primaryBlue)
                .frame(width: 20)
            
            Text(text)
                .font(.body)
                .foregroundColor(.primary)
        }
    }
}

// MARK: - Preview
#Preview {
    ContactInfoView(viewModel: ChargebackFormViewModel())
}
