//
//  CustomTextField.swift
//  figma
//
//  Created by govind mishra on 16/09/25.
//

import SwiftUI

struct CustomTextField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    let keyboardType: UIKeyboardType
    let onEditingChanged: (String) -> Void
    let hasError: Bool
    let errorMessage: String?
    
    init(
        title: String,
        placeholder: String,
        text: Binding<String>,
        keyboardType: UIKeyboardType = .default,
        hasError: Bool = false,
        errorMessage: String? = nil,
        onEditingChanged: @escaping (String) -> Void = { _ in }
    ) {
        self.title = title
        self.placeholder = placeholder
        self._text = text
        self.keyboardType = keyboardType
        self.hasError = hasError
        self.errorMessage = errorMessage
        self.onEditingChanged = onEditingChanged
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundColor(.primary)
            
            TextField(placeholder, text: $text)
                .keyboardType(keyboardType)
                .modifier(hasError ? AnyTextFieldStyleModifier(ErrorTextFieldModifier()) : AnyTextFieldStyleModifier(TextFieldModifier()))
                .onChange(of: text) { newValue in
                    onEditingChanged(newValue)
                }
            
            if hasError, let errorMessage = errorMessage {
                Text(errorMessage)
                    .font(.caption)
                    .foregroundColor(.errorRed)
                    .transition(.opacity)
            }
        }
    }
}

// MARK: - Preview
#Preview {
    VStack(spacing: 20) {
        CustomTextField(
            title: "Transaction Amount",
            placeholder: "Enter amount",
            text: .constant("$100.00"),
            keyboardType: .decimalPad
        )
        
        CustomTextField(
            title: "Merchant Name",
            placeholder: "Enter merchant name",
            text: .constant(""),
            hasError: true,
            errorMessage: "Merchant name is required"
        )
    }
    .padding()
}
