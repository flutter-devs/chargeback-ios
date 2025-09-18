//
//  ReasonSelectionCard.swift
//  figma
//
//  Created by govind mishra on 16/09/25.
//

import SwiftUI

struct ReasonSelectionCard: View {
    let reason: ChargebackReason
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 16) {
                // Icon
                Image(systemName: reason.iconName)
                    .font(.title2)
                    .foregroundColor(isSelected ? .white : .primaryBlue)
                    .frame(width: 30, height: 30)
                    .background(
                        Circle()
                            .fill(isSelected ? Color.white.opacity(0.2) : Color.primaryBlue.opacity(0.1))
                    )
                
                // Text
                VStack(alignment: .leading, spacing: 4) {
                    Text(reason.rawValue)
                        .font(.headline)
                        .foregroundColor(isSelected ? .white : .primary)
                        .multilineTextAlignment(.leading)
                    
                    Text(reasonDescription)
                        .font(.caption)
                        .foregroundColor(isSelected ? .white.opacity(0.8) : .secondary)
                        .multilineTextAlignment(.leading)
                }
                
                Spacer()
                
                // Selection indicator
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.title3)
                        .foregroundColor(.white)
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected ? Color.primaryBlue : Color.cardBackground)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(isSelected ? Color.primaryBlue : Color.borderColor, lineWidth: 1)
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private var reasonDescription: String {
        switch reason {
        case .unauthorizedTransaction:
            return "You didn't authorize this transaction"
        case .duplicateCharge:
            return "You were charged multiple times"
        case .productNotReceived:
            return "You didn't receive the product or service"
        case .productDefective:
            return "The product or service was defective"
        case .subscriptionCancelled:
            return "You cancelled but were still charged"
        case .other:
            return "Other reason not listed above"
        }
    }
}

// MARK: - Preview
#Preview {
    VStack(spacing: 12) {
        ReasonSelectionCard(
            reason: .unauthorizedTransaction,
            isSelected: true,
            onTap: {}
        )
        
        ReasonSelectionCard(
            reason: .duplicateCharge,
            isSelected: false,
            onTap: {}
        )
    }
    .padding()
}
