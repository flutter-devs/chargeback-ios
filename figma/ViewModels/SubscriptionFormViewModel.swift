import Foundation
import Combine

class SubscriptionFormViewModel: ObservableObject {
    @Published var formModel: SubscriptionFormModel
    @Published var showAppPicker = false
    @Published var showAmountInput = false
    @Published var showCategoryPicker = false
    @Published var showDatePicker = false
    @Published var showFrequencyPicker = false
    @Published var showReminderPicker = false
    
    init(formModel: SubscriptionFormModel = SubscriptionFormModel()) {
        self.formModel = formModel
    }
    
    func saveSubscription() {
        // Save subscription logic here
        print("Saving subscription: \(formModel)")
    }
    
    func deleteSubscription() {
        // Delete subscription logic here
        print("Deleting subscription: \(formModel)")
    }
}
