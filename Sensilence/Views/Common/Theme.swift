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

enum CrossPlatformTitleDisplayMode {
    case inline, large, automatic
}

extension View {
    func brandHeaderStyle() -> some View {
        self.modifier(BrandHeaderStyle())
    }

    @ViewBuilder
    func conditionalNavigationBarTitleDisplayMode(_ mode: CrossPlatformTitleDisplayMode) -> some View {
        #if os(iOS) || os(tvOS) || os(visionOS)
        switch mode {
        case .inline:
            self.navigationBarTitleDisplayMode(.inline)
        case .large:
            self.navigationBarTitleDisplayMode(.large)
        case .automatic:
            self.navigationBarTitleDisplayMode(.automatic)
        }
        #else
        self
        #endif
    }

    @ViewBuilder
    func conditionalPageTabViewStyle() -> some View {
        #if os(iOS) || os(tvOS) || os(visionOS)
        self.tabViewStyle(.page(indexDisplayMode: .always))
        #else
        self
        #endif
    }

    @ViewBuilder
    func conditionalFullScreenCover<Item: Identifiable, Content: View>(
        item: Binding<Item?>,
        @ViewBuilder content: @escaping (Item) -> Content
    ) -> some View {
        #if os(iOS) || os(tvOS) || os(visionOS)
        self.fullScreenCover(item: item, content: content)
        #else
        self.sheet(item: item, content: content)
        #endif
    }

    @ViewBuilder
    func conditionalFullScreenCover<Content: View>(
        isPresented: Binding<Bool>,
        @ViewBuilder content: @escaping () -> Content
    ) -> some View {
        #if os(iOS) || os(tvOS) || os(visionOS)
        self.fullScreenCover(isPresented: isPresented, content: content)
        #else
        self.sheet(isPresented: isPresented, content: content)
        #endif
    }
}

#if os(iOS) || os(tvOS) || os(visionOS)
let crossPlatformTrailingPlacement: ToolbarItemPlacement = .navigationBarTrailing
#else
let crossPlatformTrailingPlacement: ToolbarItemPlacement = .primaryAction
#endif
