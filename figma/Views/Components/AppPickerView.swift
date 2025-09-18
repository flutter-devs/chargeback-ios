import SwiftUI

struct AppPickerView: View {
    @Binding var selectedApp: SubscriptionApp
    @Environment(\.dismiss) var dismiss
    @State private var searchText = ""
    
    var filteredApps: [SubscriptionApp] {
        if searchText.isEmpty {
            return SubscriptionApp.allCases
        } else {
            return SubscriptionApp.allCases.filter { $0.rawValue.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    
                    TextField("Search", text: $searchText)
                        .textFieldStyle(PlainTextFieldStyle())
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                )
                .padding()
                
                // App List
                List(filteredApps) { app in
                    AppRow(app: app, isSelected: selectedApp == app) {
                        selectedApp = app
                    }
                }
                .listStyle(PlainListStyle())
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                
                ToolbarItem(placement: .principal) {
                    AppFont.medium(AppText.app, size: 18, color: AppColors.textColorSecondary)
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

struct AppRow: View {
    let app: SubscriptionApp
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                // App Icon
                appIcon
                
                AppFont.regular(app.rawValue, size: 16, color: AppColors.textColorSecondary)
                
                Spacer()
                
                if isSelected {
                    Image("checkIcon")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                }
            }
            .padding(.vertical, 4)
            .contentShape(Rectangle())
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private var appIcon: some View {
        VStack{
            Image(app.icon)
                .resizable()
                .scaledToFit()
                .frame(width: 30, height: 30)
        }
    }
    
    private var iconBackgroundColor: Color {
        switch app {
        case .netflix: return .black
        case .spotify: return .green
        case .newYorkTimes: return .white
        case .wallStreetJournal: return .gray
        case .hulu: return .black
        case .apple: return .white
        case .amazon: return .black
        }
    }
}

#Preview {
    AppPickerView(selectedApp: .constant(.netflix))
}
