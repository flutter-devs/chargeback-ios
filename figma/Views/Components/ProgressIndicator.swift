//
//  ProgressIndicator.swift
//  figma
//
//  Created by govind mishra on 16/09/25.
//

import SwiftUI

struct ProgressIndicator: View {
    let currentStep: FormStep
    let progress: Double
    
    var body: some View {
        VStack(spacing: 16) {
            // Progress Bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    // Background
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.borderColor)
                        .frame(height: 8)
                    
                    // Progress
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.primaryBlue)
                        .frame(width: geometry.size.width * progress, height: 8)
                        .animation(.easeInOut(duration: 0.3), value: progress)
                }
            }
            .frame(height: 8)
            
            // Step Indicators
            HStack(spacing: 0) {
                ForEach(FormStep.allCases, id: \.self) { step in
                    HStack(spacing: 8) {
                        // Step Circle
                        Circle()
                            .fill(step.rawValue <= currentStep.rawValue ? Color.primaryBlue : Color.borderColor)
                            .frame(width: 24, height: 24)
                            .overlay(
                                Text("\(step.rawValue + 1)")
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundColor(step.rawValue <= currentStep.rawValue ? .white : .secondary)
                            )
                        
                        // Step Title
                        VStack(alignment: .leading, spacing: 2) {
                            Text(step.title)
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(step.rawValue <= currentStep.rawValue ? .primary : .secondary)
                            
                            Text(step.description)
                                .font(.caption2)
                                .foregroundColor(.secondary)
                                .lineLimit(1)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        
                        // Connector Line
                        if step.rawValue < FormStep.allCases.count - 1 {
                            Rectangle()
                                .fill(Color.borderColor)
                                .frame(width: 1, height: 20)
                                .padding(.horizontal, 8)
                        }
                    }
                }
            }
        }
        .padding()
        .background(Color.cardBackground)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 2, x: 0, y: 1)
    }
}

// MARK: - Compact Progress Indicator
struct CompactProgressIndicator: View {
    let currentStep: FormStep
    let progress: Double
    
    var body: some View {
        VStack(spacing: 8) {
            // Progress Bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    // Background
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.borderColor)
                        .frame(height: 4)
                    
                    // Progress
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.primaryBlue)
                        .frame(width: geometry.size.width * progress, height: 4)
                        .animation(.easeInOut(duration: 0.3), value: progress)
                }
            }
            .frame(height: 4)
            
            // Step Info
            HStack {
                Text("Step \(currentStep.rawValue + 1) of \(FormStep.allCases.count)")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                Text(currentStep.title)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(.primary)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .background(Color.cardBackground)
    }
}

// MARK: - Preview
#Preview {
    VStack(spacing: 20) {
        ProgressIndicator(
            currentStep: .reasonSelection,
            progress: 0.4
        )
        
        CompactProgressIndicator(
            currentStep: .reasonSelection,
            progress: 0.4
        )
    }
    .padding()
}
