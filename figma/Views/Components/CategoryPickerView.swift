import SwiftUI

struct CategoryPickerView: View {
    @Binding var selectedCategory: SubscriptionCategory
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            List(SubscriptionCategory.allCases) { category in
                CategoryRow(category: category, isSelected: selectedCategory == category) {
                    selectedCategory = category
                }
            }
            .listStyle(PlainListStyle())
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                
                ToolbarItem(placement: .principal) {
                    AppFont.medium(AppText.category, size: 18, color: AppColors.textColorSecondary)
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
    }
}

struct CategoryRow: View {
    let category: SubscriptionCategory
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                // Category Icon
                Image(category.icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30, height: 30)
                
                AppFont.regular(category.rawValue, size: 16, color: AppColors.textColorSecondary)
                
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
        .contentShape(Rectangle())
    }
}

#Preview {
    CategoryPickerView(selectedCategory: .constant(.loan))
}
