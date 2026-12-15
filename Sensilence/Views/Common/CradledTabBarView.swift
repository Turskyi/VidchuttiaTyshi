import SwiftUI

struct CradledTabBarShape: Shape {
    var fabDiameter: CGFloat = 56
    var fabMargin: CGFloat = 14
    var cornerRadius: CGFloat = 28

    func path(in rect: CGRect) -> Path {
        let r = (fabDiameter / 2) + fabMargin
        let centerX = rect.width / 2

        var path = Path()

        // Start top-left corner
        path.move(to: CGPoint(x: cornerRadius, y: 0))

        // Left top line to notch transition
        path.addLine(to: CGPoint(x: centerX - r - 16, y: 0))

        // Smooth cubic bezier curve into notch
        path.addCurve(
            to: CGPoint(x: centerX - r, y: 10),
            control1: CGPoint(x: centerX - r - 8, y: 0),
            control2: CGPoint(x: centerX - r - 2, y: 6)
        )

        // Concave arc around FAB center
        path.addArc(
            center: CGPoint(x: centerX, y: 4),
            radius: r,
            startAngle: .degrees(170),
            endAngle: .degrees(10),
            clockwise: false
        )

        // Smooth cubic bezier curve out of notch
        path.addCurve(
            to: CGPoint(x: centerX + r + 16, y: 0),
            control1: CGPoint(x: centerX + r + 2, y: 6),
            control2: CGPoint(x: centerX + r + 8, y: 0)
        )

        // Right top line to top-right corner
        path.addLine(to: CGPoint(x: rect.width - cornerRadius, y: 0))

        // Top-right corner arc
        path.addArc(
            center: CGPoint(x: rect.width - cornerRadius, y: cornerRadius),
            radius: cornerRadius,
            startAngle: .degrees(270),
            endAngle: .degrees(360),
            clockwise: false
        )

        // Right side line down to bottom-right corner
        path.addLine(to: CGPoint(x: rect.width, y: rect.height - cornerRadius))

        // Bottom-right corner arc
        path.addArc(
            center: CGPoint(x: rect.width - cornerRadius, y: rect.height - cornerRadius),
            radius: cornerRadius,
            startAngle: .degrees(0),
            endAngle: .degrees(90),
            clockwise: false
        )

        // Bottom line to bottom-left corner
        path.addLine(to: CGPoint(x: cornerRadius, y: rect.height))

        // Bottom-left corner arc
        path.addArc(
            center: CGPoint(x: cornerRadius, y: rect.height - cornerRadius),
            radius: cornerRadius,
            startAngle: .degrees(90),
            endAngle: .degrees(180),
            clockwise: false
        )

        // Left side line up to top-left corner
        path.addLine(to: CGPoint(x: 0, y: cornerRadius))

        // Top-left corner arc
        path.addArc(
            center: CGPoint(x: cornerRadius, y: cornerRadius),
            radius: cornerRadius,
            startAngle: .degrees(180),
            endAngle: .degrees(270),
            clockwise: false
        )

        return path
    }
}

struct CradledTabBarView: View {
    @Binding var selectedTab: Int
    let onFabTap: () -> Void

    @State private var langManager = LanguageManager.shared

    var body: some View {
        ZStack(alignment: .top) {
            // Floating Pill Tab Bar Background Shape
            CradledTabBarShape(fabDiameter: 56, fabMargin: 14, cornerRadius: 28)
                .fill(Color(red: 0.12, green: 0.12, blue: 0.13))
                .overlay(
                    CradledTabBarShape(fabDiameter: 56, fabMargin: 14, cornerRadius: 28)
                        .stroke(Color.white.opacity(0.15), lineWidth: 0.8)
                )
                .shadow(color: .black.opacity(0.6), radius: 12, x: 0, y: 6)
                .frame(height: 64)

            // Tab Item Buttons (Left & Right)
            HStack(spacing: 0) {
                // Left Tab: Sense of Silence
                Button {
                    selectedTab = 0
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: "music.note.list")
                            .font(.system(size: 20, weight: selectedTab == 0 ? .bold : .medium))
                        Text(verbatim: langManager.tabSensilence)
                            .font(.caption2)
                            .fontWeight(selectedTab == 0 ? .bold : .regular)
                            .lineLimit(1)
                    }
                    .foregroundColor(selectedTab == 0 ? .brandRed : .white.opacity(0.6))
                    .frame(maxWidth: .infinity)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)

                // Center Gap for Detached Cradled FAB Notch
                Spacer()
                    .frame(width: 88)

                // Right Tab: Zigmund Afraid
                Button {
                    selectedTab = 1
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: "guitars.fill")
                            .font(.system(size: 20, weight: selectedTab == 1 ? .bold : .medium))
                        Text(verbatim: langManager.tabZigmund)
                            .font(.caption2)
                            .fontWeight(selectedTab == 1 ? .bold : .regular)
                            .lineLimit(1)
                    }
                    .foregroundColor(selectedTab == 1 ? .brandRed : .white.opacity(0.6))
                    .frame(maxWidth: .infinity)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
            .padding(.top, 10)
            .padding(.horizontal, 16)

            // Center Detached Cradled FAB Button
            Button {
                onFabTap()
            } label: {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [.brandRed, Color(red: 0.85, green: 0.15, blue: 0.25)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 56, height: 56)
                        .shadow(color: .brandRed.opacity(0.5), radius: 8, x: 0, y: 4)

                    Image(systemName: "play.tv.fill")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundColor(.white)
                }
            }
            .buttonStyle(.plain)
            .offset(y: -28)
        }
        .frame(height: 64)
        .padding(.horizontal, 20)
        .padding(.bottom, 20)
    }
}
