//
//  DescriptionView.swift
//  figma
//
//  Created by govind mishra on 16/09/25.
//

import SwiftUI

struct DescriptionView: View {
    @ObservedObject var viewModel: ChargebackFormViewModel
    @State private var characterCount: Int = 0
    
    var body: some View {
        VStack(spacing: 24) {
            // Header
            VStack(alignment: .leading, spacing: 8) {
                Text("Additional Details")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                
                Text("Please provide additional details about your chargeback request")
                    .font(.body)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            // Description Field
            VStack(alignment: .leading, spacing: 8) {
                Text("Description *")
                    .font(.headline)
                    .foregroundColor(.primary)
                
                ZStack(alignment: .topLeading) {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color(.systemGray6))
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(
                                    viewModel.validationErrors["description"] != nil ? Color.errorRed : Color.borderColor,
                                    lineWidth: 1
                                )
                        )
                        .frame(minHeight: 120)
                    
                    TextEditor(text: $viewModel.formModel.description)
                        .padding(8)
                        .background(Color.clear)
                        .onChange(of: viewModel.formModel.description) { newValue in
                            characterCount = newValue.count
                            viewModel.updateDescription(newValue)
                        }
                    
                    if viewModel.formModel.description.isEmpty {
                        Text("Please describe the issue in detail...")
                            .foregroundColor(.placeholderColor)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 16)
                            .allowsHitTesting(false)
                    }
                }
                
                // Character count and error message
                HStack {
                    if let errorMessage = viewModel.validationErrors["description"] {
                        Text(errorMessage)
                            .font(.caption)
                            .foregroundColor(.errorRed)
                    } else {
                        Text("Minimum 10 characters required")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    Text("\(characterCount)/500")
                        .font(.caption)
                        .foregroundColor(characterCount > 500 ? .errorRed : .secondary)
                }
            }
            
            // Tips Section
            VStack(alignment: .leading, spacing: 12) {
                Text("Tips for a successful chargeback:")
                    .font(.headline)
                    .foregroundColor(.primary)
                
                VStack(alignment: .leading, spacing: 8) {
                    TipRow(icon: "1.circle.fill", text: "Be specific about what went wrong")
                    TipRow(icon: "2.circle.fill", text: "Include dates and times when possible")
                    TipRow(icon: "3.circle.fill", text: "Mention any communication with the merchant")
                    TipRow(icon: "4.circle.fill", text: "Explain what you expected vs. what happened")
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

struct TipRow: View {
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
    DescriptionView(viewModel: ChargebackFormViewModel())
}
