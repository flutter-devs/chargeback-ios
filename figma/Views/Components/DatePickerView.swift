import SwiftUI

struct DatePickerView: View {
    @Binding var selectedDate: Date
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            VStack {
                DatePicker(
                    "Start Date",
                    selection: $selectedDate,
                    displayedComponents: .date
                )
                .datePickerStyle(WheelDatePickerStyle())
                .labelsHidden()
                .padding()
                
                Spacer()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                
                ToolbarItem(placement: .principal) {
                    AppFont.medium(AppText.startDate, size: 18, color: AppColors.textColorSecondary)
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
        .presentationDetents([.height(322)])
    }
}

#Preview {
    DatePickerView(selectedDate: .constant(Date()))
}
