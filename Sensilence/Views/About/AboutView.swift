import SwiftUI

struct AboutView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var langManager = LanguageManager.shared

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    AboutHeaderView()
                    FanAppNoticeView()
                    BandHistoryView()
                    OfficialLinksView()
                    SupportContactView()
                }
                .padding(20)
            }
            .background(Color.black.ignoresSafeArea())
            .navigationTitle(langManager.aboutBandTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button {
                        dismiss()
                    } label: {
                        Text(verbatim: langManager.closeButton)
                    }
                    .foregroundColor(Color.brandRed)
                }
            }
        }
    }
}

private struct AboutHeaderView: View {
    @State private var langManager = LanguageManager.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if langManager.currentLanguage == .uk {
                Text(verbatim: "«Відчуття.Тиші»")
                    .font(.largeTitle)
                    .fontWeight(.heavy)
                    .foregroundColor(.white)
            } else {
                Text(verbatim: "«Відчуття.Тиші» (Sense.Of.Silence)")
                    .font(.largeTitle)
                    .fontWeight(.heavy)
                    .foregroundColor(.white)

                Text(verbatim: "Sense.Of.Silence")
                    .font(.title3)
                    .fontWeight(.medium)
                    .foregroundColor(Color.lightGreyText)
            }
        }
    }
}

private struct FanAppNoticeView: View {
    @State private var langManager = LanguageManager.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: "info.circle.fill")
                    .foregroundColor(Color.brandRed)
                    .font(.title3)

                Text(verbatim: langManager.fanAppHeaderTitle)
                    .font(.headline)
                    .foregroundColor(.white)
            }

            Text(verbatim: langManager.fanAppNotice)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.85))
                .lineSpacing(4)

            HStack(spacing: 12) {
                if let appleMusicURL = URL(string: "https://music.apple.com/ca/artist/vidchuttya-tyshi/668763802") {
                    Link(destination: appleMusicURL) {
                        HStack(spacing: 6) {
                            Image(systemName: "music.note")
                            Text("Apple Music")
                        }
                        .font(.subheadline.weight(.semibold))
                        .padding(.vertical, 8)
                        .padding(.horizontal, 14)
                        .background(Color.brandRed)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                    }
                }

                if let youtubeURL = URL(string: "https://www.youtube.com/@sensilence") {
                    Link(destination: youtubeURL) {
                        HStack(spacing: 6) {
                            Image(systemName: "play.tv.fill")
                            Text("YouTube")
                        }
                        .font(.subheadline.weight(.semibold))
                        .padding(.vertical, 8)
                        .padding(.horizontal, 14)
                        .background(Color.white.opacity(0.15))
                        .foregroundColor(.white)
                        .cornerRadius(8)
                    }
                }
            }
            .padding(.top, 4)
        }
        .padding(16)
        .background(Color.darkCardBackground)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.brandRed.opacity(0.4), lineWidth: 1)
        )
    }
}

private struct BandHistoryView: View {
    @State private var langManager = LanguageManager.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(verbatim: langManager.bandHistoryHeader)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.white)

            Text(verbatim: langManager.bandHistorySummary)
                .font(.body)
                .foregroundColor(.white.opacity(0.9))

            Text(verbatim: langManager.bandHistoryDetail)
                .font(.subheadline)
                .foregroundColor(Color.lightGreyText)
                .lineSpacing(4)
        }
    }
}

private struct OfficialLinksView: View {
    @State private var langManager = LanguageManager.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(verbatim: langManager.officialLinksHeader)
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundColor(.white)

            VStack(spacing: 10) {
                LinkButton(title: langManager.websiteLabel, urlString: "https://sensilence.vercel.app", icon: "globe")
                LinkButton(title: "Instagram", urlString: "https://www.instagram.com/sensilence/", icon: "camera")
                LinkButton(title: "Facebook", urlString: "https://www.facebook.com/sensilence", icon: "hand.thumbsup")
                LinkButton(title: "YouTube", urlString: "https://www.youtube.com/@sensilence", icon: "play.rectangle")
                LinkButton(title: langManager.wikipediaLabel, urlString: "https://uk.wikipedia.org/wiki/%D0%92%D1%96%D0%B4%D1%87%D1%83%D1%82%D1%82%D1%8F.%D0%A2%D0%B8%D1%88%D1%96", icon: "book")
            }
        }
    }
}

private struct SupportContactView: View {
    @State private var langManager = LanguageManager.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(verbatim: langManager.supportHeader)
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundColor(.white)

            Text(verbatim: langManager.supportSubtext)
                .font(.subheadline)
                .foregroundColor(Color.lightGreyText)

            HStack(spacing: 12) {
                if let supportURL = URL(string: "https://turskyi.com/#/support") {
                    Link(destination: supportURL) {
                        HStack {
                            Image(systemName: "questionmark.circle")
                            Text(verbatim: langManager.supportButton)
                        }
                        .font(.subheadline.weight(.semibold))
                        .padding(.vertical, 10)
                        .padding(.horizontal, 16)
                        .background(Color.white.opacity(0.12))
                        .foregroundColor(.white)
                        .cornerRadius(8)
                    }
                }

                if let mailURL = URL(string: "mailto:dmytro@turskyi.com") {
                    Link(destination: mailURL) {
                        HStack {
                            Image(systemName: "envelope.fill")
                            Text("dmytro@turskyi.com")
                        }
                        .font(.subheadline.weight(.semibold))
                        .padding(.vertical, 10)
                        .padding(.horizontal, 16)
                        .background(Color.white.opacity(0.12))
                        .foregroundColor(.white)
                        .cornerRadius(8)
                    }
                }
            }
        }
    }
}

private struct LinkButton: View {
    let title: String
    let urlString: String
    let icon: String

    var body: some View {
        if let url = URL(string: urlString) {
            Link(destination: url) {
                HStack {
                    Image(systemName: icon)
                        .foregroundColor(Color.brandRed)
                        .frame(width: 24)
                    Text(verbatim: title)
                        .font(.subheadline)
                        .foregroundColor(.white)
                        .minimumScaleFactor(0.8)
                        .lineLimit(1)
                    Spacer()
                    Image(systemName: "arrow.up.right")
                        .font(.caption)
                        .foregroundColor(Color.lightGreyText)
                }
                .padding(.vertical, 12)
                .padding(.horizontal, 16)
                .background(Color.darkCardBackground)
                .cornerRadius(10)
            }
        }
    }
}
