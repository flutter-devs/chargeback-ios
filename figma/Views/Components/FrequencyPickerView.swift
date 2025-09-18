import SwiftUI

struct FrequencyPickerView: View {
    @Binding var selectedFrequency: SubscriptionFrequency
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            List(SubscriptionFrequency.allCases) { frequency in
                FrequencyRow(frequency: frequency, isSelected: selectedFrequency == frequency) {
                    selectedFrequency = frequency
                }
            }
            .listStyle(PlainListStyle())
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                
                ToolbarItem(placement: .principal) {
                    AppFont.medium(AppText.frequency, size: 18, color: AppColors.textColorSecondary)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action :{
                        dismiss()
                    }){
                        AppFont.medium(AppText.done, size: 18, color: AppColors.highliteColor)
                    }
                }
            }
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
        .presentationDetents([.height(222)])
    }
}

struct FrequencyRow: View {
    let frequency: SubscriptionFrequency
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                AppFont.regular(frequency.rawValue, size: 16, color: AppColors.textColorSecondary)
                
                Spacer()
                
                if isSelected {
                    Image("checkIcon")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                }
            }
            .padding(.vertical, 4)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    FrequencyPickerView(selectedFrequency: .constant(.weekly))
}
