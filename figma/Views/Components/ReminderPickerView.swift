import SwiftUI

struct ReminderPickerView: View {
    @Binding var selectedReminder: ReminderOption
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            List(ReminderOption.allCases) { reminder in
                ReminderRow(reminder: reminder, isSelected: selectedReminder == reminder) {
                    selectedReminder = reminder
                }
            }
            .listStyle(PlainListStyle())
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    AppFont.medium(AppText.remindMe, size: 18, color: AppColors.textColorSecondary)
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

struct ReminderRow: View {
    let reminder: ReminderOption
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                
                AppFont.regular(reminder.rawValue, size: 16, color: AppColors.textColorSecondary)
                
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
    ReminderPickerView(selectedReminder: .constant(.twoDays))
}
