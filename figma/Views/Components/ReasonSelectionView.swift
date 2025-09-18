//
//  ReasonSelectionView.swift
//  figma
//
//  Created by govind mishra on 16/09/25.
//

import SwiftUI

struct ReasonSelectionView: View {
    @ObservedObject var viewModel: ChargebackFormViewModel
    
    var body: some View {
        VStack(spacing: 24) {
            // Header
            VStack(alignment: .leading, spacing: 8) {
                Text("Reason for Chargeback")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                
                Text("Please select the reason that best describes your dispute")
                    .font(.body)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            // Reason Options
            LazyVStack(spacing: 12) {
                ForEach(ChargebackReason.allCases) { reason in
                    ReasonSelectionCard(
                        reason: reason,
                        isSelected: viewModel.formModel.reason == reason,
                        onTap: {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                viewModel.formModel.reason = reason
                            }
                        }
                    )
                }
            }
            
            Spacer()
        }
        .padding()
        .background(Color.formBackground)
    }
}

// MARK: - Preview
#Preview {
    ReasonSelectionView(viewModel: ChargebackFormViewModel())
}
