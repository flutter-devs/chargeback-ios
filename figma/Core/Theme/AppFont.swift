import SwiftUI

struct AppFont {
    
    static let graphikMedium   = "Graphik-Medium-Trail"
    static let graphikBold     = "Graphik-Bold-Trail"
    static let graphikSemibold = "Graphik-Semibold-Trail"
    static let graphikLight    = "Graphik-Light-Trail"
    static let graphikRegular    = "Graphik-Regular-Trail"
    

    private static let defaultSize: CGFloat = 14
    private static let defaultColor: Color = AppColors.textColorSecondary
    
    
    static func regular(_ text: String,
                       size: CGFloat = defaultSize,
                       color: Color = defaultColor) -> some View {
        Text(text)
            .font(.custom(graphikRegular, size: size))
            .foregroundColor(color)
    }
    
    static func medium(_ text: String,
                       size: CGFloat = defaultSize,
                       color: Color = defaultColor) -> some View {
        Text(text)
            .font(.custom(graphikMedium, size: size))
            .foregroundColor(color)
    }
    
    static func bold(_ text: String,
                     size: CGFloat = defaultSize,
                     color: Color = defaultColor) -> some View {
        Text(text)
            .font(.custom(graphikBold, size: size))
            .foregroundColor(color)
    }
    
    static func semibold(_ text: String,
                         size: CGFloat = defaultSize,
                         color: Color = defaultColor) -> some View {
        Text(text)
            .font(.custom(graphikSemibold, size: size))
            .foregroundColor(color)
    }
    
    static func light(_ text: String,
                      size: CGFloat = defaultSize,
                      color: Color = defaultColor) -> some View {
        Text(text)
            .font(.custom(graphikLight, size: size))
            .foregroundColor(color)
    }
}
