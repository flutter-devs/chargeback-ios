//
//  TransactionDetailsView.swift
//  figma
//
//  Created by govind mishra on 16/09/25.
//

import SwiftUI

struct TransactionDetailsView: View {
    @ObservedObject var viewModel: ChargebackFormViewModel
    
    var body: some View {
        VStack(spacing: 24) {
            // Header
            VStack(alignment: .leading, spacing: 8) {
                Text("Transaction Details")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                
                Text("Please provide the details of the transaction you want to dispute")
                    .font(.body)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            // Form Fields
            VStack(spacing: 20) {
                // Transaction Amount
                CustomTextField(
                    title: "Transaction Amount *",
                    placeholder: "Enter amount (e.g., $100.00)",
                    text: $viewModel.formModel.transactionAmount,
                    keyboardType: .decimalPad,
                    hasError: viewModel.validationErrors["transactionAmount"] != nil,
                    errorMessage: viewModel.validationErrors["transactionAmount"],
                    onEditingChanged: { value in
                        viewModel.updateTransactionAmount(value)
                    }
                )
                
                // Transaction Date
                VStack(alignment: .leading, spacing: 8) {
                    Text("Transaction Date *")
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    DatePicker(
                        "Select date",
                        selection: $viewModel.formModel.transactionDate,
                        displayedComponents: .date
                    )
                    .datePickerStyle(.compact)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color(.systemGray4), lineWidth: 1)
                    )
                }
                
                // Merchant Name
                CustomTextField(
                    title: "Merchant Name *",
                    placeholder: "Enter merchant name",
                    text: $viewModel.formModel.merchantName,
                    hasError: viewModel.validationErrors["merchantName"] != nil,
                    errorMessage: viewModel.validationErrors["merchantName"],
                    onEditingChanged: { value in
                        viewModel.updateMerchantName(value)
                    }
                )
                
                // Card Number
                CustomTextField(
                    title: "Card Number *",
                    placeholder: "Enter last 4 digits of your card",
                    text: $viewModel.formModel.cardNumber,
                    keyboardType: .numberPad,
                    hasError: viewModel.validationErrors["cardNumber"] != nil,
                    errorMessage: viewModel.validationErrors["cardNumber"],
                    onEditingChanged: { value in
                        viewModel.updateCardNumber(value)
                    }
                )
            }
            
            Spacer()
        }
        .padding()
        .background(Color.formBackground)
    }
}

// MARK: - Preview
#Preview {
    TransactionDetailsView(viewModel: ChargebackFormViewModel())
}
