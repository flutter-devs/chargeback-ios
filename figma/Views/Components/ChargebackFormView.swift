//
//  ChargebackFormView.swift
//  figma
//
//  Created by govind mishra on 16/09/25.
//

import SwiftUI

struct ChargebackFormView: View {
    @StateObject private var viewModel = ChargebackFormViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Progress Indicator
                CompactProgressIndicator(
                    currentStep: viewModel.currentStep,
                    progress: viewModel.progress
                )
                
                // Main Content
                TabView(selection: $viewModel.currentStep) {
                    TransactionDetailsView(viewModel: viewModel)
                        .tag(FormStep.transactionDetails)
                    
                    ReasonSelectionView(viewModel: viewModel)
                        .tag(FormStep.reasonSelection)
                    
                    DescriptionView(viewModel: viewModel)
                        .tag(FormStep.description)
                    
                    ContactInfoView(viewModel: viewModel)
                        .tag(FormStep.contactInfo)
                    
                    ReviewView(viewModel: viewModel)
                        .tag(FormStep.review)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .animation(.easeInOut(duration: 0.3), value: viewModel.currentStep)
                
                // Navigation Buttons
                HStack(spacing: 16) {
                    // Back Button
                    Button(action: {
                        viewModel.previousStep()
                    }) {
                        HStack(spacing: 8) {
                            Image(systemName: "chevron.left")
                            Text("Back")
                        }
                    }
                    .secondaryButtonStyle()
                    .disabled(!viewModel.canGoBack)
                    
                    // Next/Submit Button
                    Button(action: {
                        if viewModel.currentStep == .review {
                            viewModel.submitForm()
                        } else {
                            viewModel.nextStep()
                        }
                    }) {
                        HStack(spacing: 8) {
                            if viewModel.currentStep == .review {
                                Text("Submit")
                            } else {
                                Text("Next")
                                Image(systemName: "chevron.right")
                            }
                        }
                    }
                    .primaryButtonStyle()
                    .disabled(!viewModel.canProceed)
                }
                .padding()
                .background(Color.cardBackground)
                .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: -2)
            }
            .navigationTitle("Chargeback Request")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Reset") {
                        viewModel.resetForm()
                    }
                    .disabled(viewModel.currentStep == .transactionDetails)
                }
            }
        }
        .loadingOverlay(isLoading: viewModel.isLoading)
        .alert("Chargeback Request", isPresented: $viewModel.showAlert) {
            Button("OK") {
                if viewModel.alertMessage.contains("successfully") {
                    dismiss()
                }
            }
        } message: {
            Text(viewModel.alertMessage)
        }
    }
}

// MARK: - Preview
#Preview {
    ChargebackFormView()
}
