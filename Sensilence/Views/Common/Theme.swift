import SwiftUI

extension Color {
    static let brandRed = Color(red: 0.9, green: 0.08, blue: 0.08)
    static let darkBackground = Color(red: 0.05, green: 0.05, blue: 0.05)
    static let darkCardBackground = Color(red: 0.12, green: 0.12, blue: 0.12)
    static let lightGreyText = Color(white: 0.7)
}

struct BrandHeaderStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.title2)
            .fontWeight(.bold)
            .foregroundColor(.white)
    }
}

extension View {
    func brandHeaderStyle() -> some View {
        self.modifier(BrandHeaderStyle())
    }
}
