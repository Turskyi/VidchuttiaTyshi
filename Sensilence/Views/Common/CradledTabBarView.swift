import SwiftUI

struct CradledTabBarShape: Shape {
    var fabDiameter: CGFloat = 56
    var fabMargin: CGFloat = 8

    func path(in rect: CGRect) -> Path {
        let r = (fabDiameter / 2) + fabMargin
        let centerX = rect.width / 2

        var path = Path()

        // Start top-left
        path.move(to: CGPoint(x: 0, y: 0))

        // Left top line to notch
        path.addLine(to: CGPoint(x: centerX - r - 12, y: 0))

        // Smooth curve down into notch
        path.addCurve(
            to: CGPoint(x: centerX - r, y: 6),
            control1: CGPoint(x: centerX - r - 6, y: 0),
            control2: CGPoint(x: centerX - r - 2, y: 4)
        )

        // Concave arc around FAB center
        path.addArc(
            center: CGPoint(x: centerX, y: 0),
            radius: r,
            startAngle: .degrees(180),
            endAngle: .degrees(0),
            clockwise: false
        )

        // Smooth curve up out of notch
        path.addCurve(
            to: CGPoint(x: centerX + r + 12, y: 0),
            control1: CGPoint(x: centerX + r + 2, y: 4),
            control2: CGPoint(x: centerX + r + 6, y: 0)
        )

        // Right top line
        path.addLine(to: CGPoint(x: rect.width, y: 0))

        // Bottom right
        path.addLine(to: CGPoint(x: rect.width, y: rect.height))

        // Bottom left
        path.addLine(to: CGPoint(x: 0, y: rect.height))

        // Close path
        path.closeSubpath()

        return path
    }
}

struct CradledTabBarView: View {
    @Binding var selectedTab: Int
    let onFabTap: () -> Void

    @State private var langManager = LanguageManager.shared

    var body: some View {
        ZStack(alignment: .top) {
            // Tab Bar Background Shape
            CradledTabBarShape(fabDiameter: 56, fabMargin: 8)
                .fill(Color(red: 0.11, green: 0.11, blue: 0.12))
                .overlay(
                    CradledTabBarShape(fabDiameter: 56, fabMargin: 8)
                        .stroke(Color.white.opacity(0.12), lineWidth: 0.5)
                )
                .shadow(color: .black.opacity(0.5), radius: 10, x: 0, y: -4)
                .frame(height: 65)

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

                // Center Gap for Cradled FAB Notch
                Spacer()
                    .frame(width: 80)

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

            // Center Cradled FAB Button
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
                        .shadow(color: .brandRed.opacity(0.45), radius: 8, x: 0, y: 4)

                    Image(systemName: "play.tv.fill")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundColor(.white)
                }
            }
            .buttonStyle(.plain)
            .offset(y: -24)
        }
        .frame(height: 65)
    }
}
