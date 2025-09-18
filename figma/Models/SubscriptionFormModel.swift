import Foundation

enum SubscriptionApp: String, CaseIterable, Identifiable {
    case netflix = "Netflix"
    case spotify = "Spotify"
    case newYorkTimes = "New York Times"
    case wallStreetJournal = "Wall Street Journal"
    case hulu = "Hulu"
    case apple = "Apple"
    case amazon = "Amazon"
    
    var id: String { self.rawValue }
    
    var icon: String {
        switch self {
        case .netflix: return "netflix"
        case .spotify: return "spotify"
        case .newYorkTimes: return "newyorktimes"
        case .wallStreetJournal: return "wsj"
        case .hulu: return "hulu"
        case .apple: return "apple"
        case .amazon: return "amazon"
        }
    }
}

enum SubscriptionCategory: String, CaseIterable, Identifiable {
    case subscription = "Subscription"
    case utility = "Utility"
    case cardPayment = "Card Payment"
    case loan = "Loan"
    case rent = "Rent"
    
    var id: String { self.rawValue }
    
    var icon: String {
        switch self {
        case .subscription: return "subscription"
        case .utility: return "utility"
        case .cardPayment: return "cardPayment"
        case .loan: return "loan"
        case .rent: return "rent"
        }
    }
}

enum SubscriptionFrequency: String, CaseIterable, Identifiable {
    case weekly = "Weekly"
    case monthly = "Monthly"
    case annually = "Annually"
    
    var id: String { self.rawValue }
}

enum ReminderOption: String, CaseIterable, Identifiable {
    case oneDay = "1 day before"
    case twoDays = "2 days before"
    case threeDays = "3 days before"
    case oneWeek = "1 week before"
    
    var id: String { self.rawValue }
}

struct SubscriptionFormModel {
    var app: SubscriptionApp = .netflix
    var amount: String = "50.00"
    var category: SubscriptionCategory = .loan
    var startDate: Date = Calendar.current.date(from: DateComponents(year: 2025, month: 4, day: 12)) ?? Date()
    var frequency: SubscriptionFrequency = .weekly
    var remindMe: ReminderOption = .twoDays
    var isActive: Bool = true
}
