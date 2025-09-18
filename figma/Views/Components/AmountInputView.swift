import SwiftUI

//struct AmountInputView: View {
//    @Binding var amount: String
//    @Environment(\.dismiss) var dismiss
//    @State private var inputAmount: String = ""
//    
//    var body: some View {
//        NavigationView {
//            VStack(spacing: 0) {
//                // Amount Display
//                HStack {
//                    Text("$")
//                        .font(.largeTitle)
//                        .fontWeight(.medium)
//                    
//                    Text(inputAmount.isEmpty ? "0" : inputAmount)
//                        .font(.largeTitle)
//                        .fontWeight(.medium)
//                }
//                .frame(maxWidth: .infinity)
//                .padding(.vertical, 40)
//                .background(Color(.systemGray6))
//                .cornerRadius(12)
//                .padding()
//                
//                // Number Pad
//                numberPad
//                
//                Spacer()
//            }
//            .navigationTitle("Amount")
//            .navigationBarTitleDisplayMode(.inline)
//            .toolbar {
//                ToolbarItem(placement: .navigationBarTrailing) {
//                    Button("Done") {
//                        amount = inputAmount
//                        dismiss()
//                    }
//                    .foregroundColor(.blue)
//                }
//            }
//        }
//        .onAppear {
//            inputAmount = amount
//        }
//    }
//    
//    private var numberPad: some View {
//        VStack(spacing: 1) {
//            // Row 1: 1, 2, 3
//            HStack(spacing: 1) {
//                numberButton("1")
//                numberButton("2")
//                numberButton("3")
//            }
//            
//            // Row 2: 4, 5, 6
//            HStack(spacing: 1) {
//                numberButton("4")
//                numberButton("5")
//                numberButton("6")
//            }
//            
//            // Row 3: 7, 8, 9
//            HStack(spacing: 1) {
//                numberButton("7")
//                numberButton("8")
//                numberButton("9")
//            }
//            
//            // Row 4: 0
//            HStack(spacing: 1) {
//                numberButton("0")
//            }
//        }
//        .padding()
//    }
//    
//    private func numberButton(_ number: String) -> some View {
//        Button(action: {
//            if inputAmount == "0" {
//                inputAmount = number
//            } else {
//                inputAmount += number
//            }
//        }) {
//            Text(number)
//                .font(.title2)
//                .fontWeight(.medium)
//                .foregroundColor(.primary)
//                .frame(maxWidth: .infinity)
//                .frame(height: 50)
//                .background(Color(.systemBackground))
//                .cornerRadius(8)
//        }
//        .buttonStyle(PlainButtonStyle())
//    }
//}


struct AmountBottomSheet: View {
//    @Binding var isPresented: Bool
    @Environment(\.dismiss) private var dismiss
    @Binding var amount: String
    
    let spacing: CGFloat = 12
    
    // Mapping numbers to their alphabet labels
        let keyLabels: [String: String] = [
            "1": "",
            "2": "ABC",
            "3": "DEF",
            "4": "GHI",
            "5": "JKL",
            "6": "MNO",
            "7": "PQRS",
            "8": "TUV",
            "9": "WXYZ",
            "0": ""
        ]
    
    var body: some View {
        VStack(spacing: 16) {
            Spacer(minLength: 40)
            
            HStack {
                Spacer()
                Button("Done") {
                    dismiss()
                }
                .font(.headline)
                .foregroundColor(AppColors.highliteColor)
                .padding(.trailing, 16)
            }
            .overlay(
                Text("Amount")
                    .font(.headline)
            )
            .padding(.horizontal)

            
            // Amount display (left aligned)
            HStack {
                Text("$\(amount.isEmpty ? "0" : amount)").font(.callout)
                Spacer()
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 30)
                    .stroke(Color.gray.opacity(0.3))
            )
            .padding(.horizontal)
            
            // Custom Number Pad
            VStack(spacing: 5) {
            
                Spacer()
                
                ForEach([["1","2","3"], ["4","5","6"], ["7","8","9"]], id: \.self) { row in
                    HStack(spacing: 5) {
                        ForEach(row, id: \.self) { number in
                            numberButton(number, letters: keyLabels[number] ?? "")
                        }
                    }
                }
                
                // Last row: 0 and Delete
                HStack(spacing: spacing) {
                    Spacer(minLength: 20)
                    numberButton("0", letters: keyLabels["0"] ?? "")
                    Button(action: {
                        if !amount.isEmpty {
                            amount.removeLast()
                        }
                    }) {
                        Image(systemName: "delete.left",)
                            .font(.title2)
                            .frame(maxWidth: .infinity, minHeight: 50)
                            .foregroundColor(Color.black)
                            .background(Color.white)
                            .cornerRadius(4)
                    }
                    Spacer(minLength: 0)
                }
                
                VStack(spacing: spacing) {
                    Spacer(minLength: 50)
                }
            }
            .padding(.horizontal)
            .background(Color.gray.opacity(0.15))
            
            Spacer()
        }
        .presentationDetents([.height(400)])
        .presentationDragIndicator(.visible)
        
    }
    
    // Helper for number buttons
    private func numberButton(_ value: String, letters: String) -> some View {
            Button(action: {
                if amount == "0" { amount = "" }
                amount.append(value)
            }) {
                VStack(spacing: 2) {
                    Text(value)
                        .font(.callout)
                        .foregroundColor(Color.black)
                    if !letters.isEmpty {
                        Text(letters)
                            .font(.caption2)
                            .foregroundColor(.gray)
                    }
                }
                .frame(maxWidth: .infinity, minHeight: 50)
                .background(Color.white)
                .cornerRadius(4)
                .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 1)
            }
        }
}

