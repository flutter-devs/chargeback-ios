import SwiftUI

struct EditSubscriptionView: View {
    @StateObject private var viewModel = SubscriptionFormViewModel()
    @Environment(\.dismiss) var dismiss
    
    @State private var showSheet = true
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Subscription Summary Card
                subscriptionSummaryCard
                
                // Form Fields
                formFields
                
                Spacer()
                
                // Delete Button
                deleteButton
            }
            .background(Color(red: 248/255, green: 248/255, blue: 248/255))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                
                ToolbarItem(placement: .principal) {
                    AppFont.medium(AppText.editSubscription, size: 18)
                }
                
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        dismiss()
                    }) {
                        Image("backbutton")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.primary)
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    
                    Button(action :{
                        viewModel.saveSubscription()
                        dismiss()
                    }){
                        AppFont.medium(AppText.save, size: 18, color: AppColors.highliteColor)
                    }
                }
            }
        }
        .sheet(isPresented: $viewModel.showAppPicker) {
            AppPickerView(selectedApp: $viewModel.formModel.app)
        }
        .sheet(isPresented: $viewModel.showAmountInput) {
            AmountBottomSheet(amount: $viewModel.formModel.amount)
        }
        .sheet(isPresented: $viewModel.showCategoryPicker) {
            CategoryPickerView(selectedCategory: $viewModel.formModel.category)
        }
        .sheet(isPresented: $viewModel.showDatePicker) {
            DatePickerView(selectedDate: $viewModel.formModel.startDate)
        }
        .sheet(isPresented: $viewModel.showFrequencyPicker) {
            FrequencyPickerView(selectedFrequency: $viewModel.formModel.frequency)
        }
        .sheet(isPresented: $viewModel.showReminderPicker) {
            ReminderPickerView(selectedReminder: $viewModel.formModel.remindMe)
        }
    }
    
    private var subscriptionSummaryCard: some View {
        HStack(spacing: 16) {
            // App Icon
            appIcon
            
            VStack(alignment: .leading, spacing: 4) {
                
                AppFont.medium(viewModel.formModel.app.rawValue, size: 18)
                
                AppFont.regular("$\(viewModel.formModel.amount)", size: 16, color: AppColors.textColorPrimary)
            }
            
            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
        )
        .padding(.horizontal)
        .padding(.top)
    }
    
    private var appIcon: some View {
        
        VStack{
            Image(viewModel.formModel.app.icon)
                .resizable()
                .scaledToFit()
                .frame(width: 50, height: 50)
        }
    }
    
    private var formFields: some View {
        VStack(spacing: 16) {
            // Basic Info Card
            VStack(spacing: 0) {
                formFieldRow(
                    title: AppText.app,
                    icon: "",
                    value: viewModel.formModel.app.rawValue,
                    hasPicker: true,
                    action: { viewModel.showAppPicker = true }
                )
                
                Divider().padding(.horizontal, 16)
                
                formFieldRow(
                    title: AppText.amount,
                    icon: "",
                    value: "$\(viewModel.formModel.amount)",
                    hasPicker: false,
                    action: { viewModel.showAmountInput = true }
                )
                
                Divider().padding(.horizontal, 16)
                
                formFieldRow(
                    title: AppText.category,
                    icon:viewModel.formModel.category.icon,
                    value: viewModel.formModel.category.rawValue,
                    hasPicker: true,
                    action: { viewModel.showCategoryPicker = true }
                )
                
                Divider().padding(.horizontal, 16)
            }
            .background(Color.white)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
            )
        
            VStack(spacing: 10) {
                
                formFieldRow(
                    title: AppText.startDate,
                    icon: "",
                    value: viewModel.formModel.startDate.formatted(date: .abbreviated, time: .omitted),
                    hasPicker: false,
                    isDate: true,
                    action: { viewModel.showDatePicker = true }
                )
                
                Divider().padding(.horizontal, 16)
                
                formFieldRow(
                    title: AppText.frequency,
                    icon: "",
                    value: viewModel.formModel.frequency.rawValue,
                    hasPicker: true,
                    action: { viewModel.showFrequencyPicker = true }
                )
                
                Divider().padding(.horizontal, 16)
                
                formFieldRow(
                    title: AppText.remindMe,
                    icon: "",
                    value: viewModel.formModel.remindMe.rawValue,
                    hasPicker: true,
                    action: { viewModel.showReminderPicker = true }
                )
                
                Divider().padding(.horizontal, 16)
                
                HStack {
                    AppFont.regular(AppText.active, size: 16, color: AppColors.textColorPrimary)
                    Spacer()
                    Toggle("", isOn: $viewModel.formModel.isActive).toggleStyle(SwitchToggleStyle(tint: AppColors.switchButtonColor))
                }
                .padding()
            }
            .background(Color.white)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
            )
            
        }
        .background(AppColors.primaryBackgroundColor)
        .padding(.horizontal)
        .padding(.top, 16)
    }
    
    private func formFieldRow(title: String, icon: String ,value: String, hasPicker: Bool, isDate: Bool = false ,action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                AppFont.regular(title, size: 16, color: AppColors.textColorPrimary)
                Spacer()
                HStack(spacing: 8) {
                    if icon.count > 1 {
                        Image(icon)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20, height: 20)
                    }
                    
                    if isDate {
                        AppFont.regular(value, size: 16)
                            .padding(4)
                            .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(AppColors.primaryBackgroundColor)
                                )
                    }else{
                        AppFont.regular(value, size: 16)
                    }
                    
                    if hasPicker {
                        Image("vArrow")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 18, height: 18)
                    }
                }
            }
            .padding()
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private var deleteButton: some View {
        Button(action: {
            viewModel.deleteSubscription()
            dismiss()
        }) {
            
            AppFont.medium(
                AppText.delete,
                size: 16,
                color: AppColors.errorColor
            )
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
            )
//            Text("Delete")
//                .font(.custom("Graphik Trial", size: 16))
//                .fontWeight(.regular)
//                .foregroundColor(.red)
//                .lineSpacing(6)
//                .frame(maxWidth: .infinity)
//                .padding()
//                .background(Color.white)
//                .cornerRadius(12)
//                .overlay(
//                    RoundedRectangle(cornerRadius: 12)
//                        .stroke(Color.gray.opacity(0.3), lineWidth: 1)
//                )
        }
        .padding(.horizontal)
        .padding(.bottom, 32)
    }
}

#Preview {
    EditSubscriptionView()
}
