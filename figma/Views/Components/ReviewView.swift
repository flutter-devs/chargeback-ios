//
//  ReviewView.swift
//  figma
//
//  Created by govind mishra on 16/09/25.
//

import SwiftUI

struct ReviewView: View {
    @ObservedObject var viewModel: ChargebackFormViewModel
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("Review & Submit")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                    
                    Text("Please review your information before submitting your chargeback request")
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                // Review Sections
                VStack(spacing: 20) {
                    // Transaction Details
                    ReviewSection(
                        title: "Transaction Details",
                        icon: "creditcard"
                    ) {
                        ReviewRow(label: "Amount", value: viewModel.formModel.transactionAmount.formatCurrency())
                        ReviewRow(label: "Date", value: Formatters.dateDisplay.string(from: viewModel.formModel.transactionDate))
                        ReviewRow(label: "Merchant", value: viewModel.formModel.merchantName)
                        ReviewRow(label: "Card", value: viewModel.formModel.cardNumber.maskCardNumber())
                    }
                    
                    // Reason
                    ReviewSection(
                        title: "Reason for Chargeback",
                        icon: "exclamationmark.triangle"
                    ) {
                        ReviewRow(label: "Reason", value: viewModel.formModel.reason.rawValue)
                        ReviewRow(label: "Description", value: viewModel.formModel.description)
                    }
                    
                    // Contact Information
                    ReviewSection(
                        title: "Contact Information",
                        icon: "person.circle"
                    ) {
                        ReviewRow(label: "Email", value: viewModel.formModel.contactInfo.email.maskEmail())
                        ReviewRow(label: "Phone", value: viewModel.formModel.contactInfo.phoneNumber)
                        ReviewRow(label: "Preferred Contact", value: viewModel.formModel.contactInfo.preferredContactMethod.rawValue)
                    }
                }
                
                // Terms and Conditions
                VStack(alignment: .leading, spacing: 12) {
                    Text("Terms & Conditions")
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text("By submitting this chargeback request, you confirm that:")
                        .font(.body)
                        .foregroundColor(.secondary)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        TermsRow(text: "The information provided is accurate and complete")
                        TermsRow(text: "You have attempted to resolve this issue with the merchant")
                        TermsRow(text: "You understand that false claims may result in account closure")
                        TermsRow(text: "You agree to cooperate with the investigation process")
                    }
                }
                .padding()
                .background(Color.secondaryBlue)
                .cornerRadius(12)
            }
            .padding()
        }
        .background(Color.formBackground)
    }
}

struct ReviewSection<Content: View>: View {
    let title: String
    let icon: String
    let content: Content
    
    init(title: String, icon: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.icon = icon
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .foregroundColor(.primaryBlue)
                    .frame(width: 20)
                
                Text(title)
                    .font(.headline)
                    .foregroundColor(.primary)
            }
            
            content
        }
        .padding()
        .background(Color.cardBackground)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 2, x: 0, y: 1)
    }
}

struct ReviewRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .font(.body)
                .foregroundColor(.secondary)
            
            Spacer()
            
            Text(value)
                .font(.body)
                .fontWeight(.medium)
                .foregroundColor(.primary)
                .multilineTextAlignment(.trailing)
        }
    }
}

struct TermsRow: View {
    let text: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "checkmark.circle.fill")
                .foregroundColor(.successGreen)
                .frame(width: 16)
            
            Text(text)
                .font(.body)
                .foregroundColor(.primary)
        }
    }
}

// MARK: - Preview
#Preview {
    ReviewView(viewModel: ChargebackFormViewModel())
}
