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
                    BandPhotosView()
                    OfficialLinksView()
                    SupportContactView()
                }
                .padding(20)
                .frame(maxWidth: 720)
                .frame(maxWidth: .infinity)
            }
            .background(Color.black.ignoresSafeArea())
            .navigationTitle(langManager.aboutBandTitle)
            .conditionalNavigationBarTitleDisplayMode(.inline)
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
                LinkButton(
                    title: langManager.officialWebsiteLabel,
                    subtitle: langManager.officialWebsiteDomain,
                    urlString: langManager.officialWebsiteUrl,
                    icon: "globe"
                )
                LinkButton(
                    title: langManager.lyricsArchiveLabel,
                    subtitle: langManager.lyricsArchiveDomain,
                    urlString: langManager.lyricsArchiveUrl,
                    icon: "globe"
                )
                LinkButton(
                    title: "Apple Music",
                    urlString: "https://music.apple.com/ca/artist/vidchuttya-tyshi/668763802",
                    icon: "music.note"
                )
                LinkButton(
                    title: "Bandcamp",
                    urlString: "https://sensilence.bandcamp.com",
                    icon: "headphones"
                )
                LinkButton(
                    title: "Instagram",
                    urlString: "https://www.instagram.com/sensilence/",
                    icon: "camera"
                )
                LinkButton(
                    title: "Facebook",
                    urlString: "https://www.facebook.com/sensilence",
                    icon: "hand.thumbsup"
                )
                LinkButton(
                    title: "YouTube",
                    urlString: "https://www.youtube.com/@sensilence",
                    icon: "play.rectangle"
                )
                LinkButton(
                    title: langManager.wikipediaLabel,
                    urlString: langManager.wikipediaUrl,
                    icon: "book"
                )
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

                if let mailURL = URL(string: "mailto:support@vidchuttiatyshi.com") {
                    Link(destination: mailURL) {
                        HStack {
                            Image(systemName: "envelope.fill")
                            Text("support@vidchuttiatyshi.com")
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
    var subtitle: String? = nil
    let urlString: String
    let icon: String

    var body: some View {
        if let url = URL(string: urlString) {
            Link(destination: url) {
                HStack {
                    Image(systemName: icon)
                        .foregroundColor(Color.brandRed)
                        .frame(width: 24)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(verbatim: title)
                            .font(.subheadline)
                            .foregroundColor(.white)
                            .minimumScaleFactor(0.8)
                            .lineLimit(1)
                        if let subtitle = subtitle, !subtitle.isEmpty {
                            Text(verbatim: subtitle)
                                .font(.caption)
                                .foregroundColor(Color.lightGreyText)
                        }
                    }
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

struct BandPhoto: Identifiable, Hashable {
    let id: String
    let url: String
    let captionUk: String
    let captionEn: String
    let alt: String

    func caption(for lang: AppLanguage) -> String {
        lang == .uk ? captionUk : captionEn
    }

    static let allPhotos: [BandPhoto] = [
        BandPhoto(
            id: "vt",
            url: "https://sensilence.turskyi.com/images/band/vt.jpg",
            captionUk: "Фото гурту",
            captionEn: "Band photo",
            alt: "Відчуття.Тиші — vt"
        ),
        BandPhoto(
            id: "hero-singer-bw",
            url: "https://sensilence.turskyi.com/images/band/hero-singer-bw.jpg",
            captionUk: "Соліст біля мікрофону",
            captionEn: "Singer at the microphone",
            alt: "Відчуття.Тиші — Hero singer black and white"
        ),
        BandPhoto(
            id: "keys-hands-bw",
            url: "https://sensilence.turskyi.com/images/band/keys-hands-bw.jpg",
            captionUk: "Гра на клавішних у чорно-білих тонах",
            captionEn: "Playing keyboards in black and white",
            alt: "Відчуття.Тиші — Keys hands black and white"
        ),
        BandPhoto(
            id: "band-live-outside",
            url: "https://sensilence.turskyi.com/images/band/band-live-outside.jpg",
            captionUk: "Виступ під відкритим небом",
            captionEn: "Outdoor live performance",
            alt: "Відчуття.Тиші — Band live outside"
        ),
        BandPhoto(
            id: "band-studio-dark",
            url: "https://sensilence.turskyi.com/images/band/band-studio-dark.jpg",
            captionUk: "Студійна фотосесія",
            captionEn: "Dark studio photoshoot",
            alt: "Відчуття.Тиші — Band in dark studio"
        ),
        BandPhoto(
            id: "band-walking-forest",
            url: "https://sensilence.turskyi.com/images/band/band-walking-forest.jpg",
            captionUk: "Прогулянка у лісі",
            captionEn: "Walking in the forest",
            alt: "Відчуття.Тиші — Band walking in forest"
        ),
        BandPhoto(
            id: "dima-vt",
            url: "https://sensilence.turskyi.com/images/band/dima-vt.jpg",
            captionUk: "Дмитро Турський (клавішні)",
            captionEn: "Dmytro Turskyi (keyboards)",
            alt: "Відчуття.Тиші — Dima vt"
        ),
        BandPhoto(
            id: "live",
            url: "https://sensilence.turskyi.com/images/band/live.jpg",
            captionUk: "Концертний виступ",
            captionEn: "Live concert performance",
            alt: "Відчуття.Тиші — Live performance"
        ),
        BandPhoto(
            id: "live-keys-blue",
            url: "https://sensilence.turskyi.com/images/band/live-keys-blue.jpg",
            captionUk: "Клавішні наживо у синьому світлі",
            captionEn: "Live keyboards under blue lights",
            alt: "Відчуття.Тиші — Live keys blue lighting"
        ),
        BandPhoto(
            id: "shooting",
            url: "https://sensilence.turskyi.com/images/band/shooting.jpg",
            captionUk: "Зйомки кліпу та фотосесія",
            captionEn: "Music video shoot & photoshoot",
            alt: "Відчуття.Тиші — Photoshoot"
        ),
        BandPhoto(
            id: "band-lineup-outside",
            url: "https://sensilence.turskyi.com/images/band/band-lineup-outside.jpg",
            captionUk: "Склад гурту на природі",
            captionEn: "Band lineup outdoors",
            alt: "Відчуття.Тиші — Band lineup outside"
        )
    ]
}

private struct BandPhotosView: View {
    @State private var langManager = LanguageManager.shared
    @State private var selectedPhotoIndex: Int? = nil

    private let photos = BandPhoto.allPhotos

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(verbatim: langManager.photosHeader)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text(verbatim: langManager.photosSubtitle)
                        .font(.subheadline)
                        .foregroundColor(Color.lightGreyText)
                }

                Spacer()

                Text(verbatim: "\(photos.count)")
                    .font(.caption.weight(.bold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.brandRed)
                    .cornerRadius(12)
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(0..<photos.count, id: \.self) { index in
                        let photo = photos[index]
                        Button {
                            selectedPhotoIndex = index
                        } label: {
                            AsyncImage(url: URL(string: photo.url)) { phase in
                                switch phase {
                                case .success(let image):
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                case .failure:
                                    Color.darkCardBackground
                                        .overlay(
                                            Image(systemName: "photo")
                                                .foregroundColor(.brandRed)
                                        )
                                case .empty:
                                    Color.darkCardBackground
                                        .overlay(
                                            ProgressView()
                                                .tint(.white)
                                        )
                                @unknown default:
                                    Color.darkCardBackground
                                }
                            }
                            .frame(width: 135, height: 175, alignment: .top)
                            .contentShape(Rectangle())
                            .clipped()
                            .cornerRadius(10)
                        }
                        .buttonStyle(.plain)
                        .contentShape(Rectangle())
                    }
                }
            }
        }
        .conditionalFullScreenCover(item: Binding(
            get: {
                if let index = selectedPhotoIndex, index < photos.count {
                    return PhotoDetailItem(index: index)
                }
                return nil
            },
            set: { newValue in
                selectedPhotoIndex = newValue?.index
            }
        )) { item in
            PhotoLightboxView(photos: photos, initialIndex: item.index)
                .id(item.index)
        }
    }
}

private struct PhotoDetailItem: Identifiable {
    let index: Int
    var id: Int { index }
}

private struct PhotoLightboxView: View {
    let photos: [BandPhoto]
    @State private var selectedIndex: Int
    @Environment(\.dismiss) private var dismiss

    init(photos: [BandPhoto], initialIndex: Int) {
        self.photos = photos
        self._selectedIndex = State(initialValue: initialIndex)
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 0) {
                // Top Header Controls
                HStack {
                    Text(verbatim: "\(selectedIndex + 1) / \(photos.count)")
                        .font(.subheadline.weight(.semibold))
                        .foregroundColor(.white.opacity(0.8))

                    Spacer()

                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                            .foregroundColor(.white.opacity(0.8))
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 12)

                // Swipeable Image Pager with Navigation Overlay
                ZStack {
                    TabView(selection: $selectedIndex) {
                        ForEach(0..<photos.count, id: \.self) { index in
                            let photo = photos[index]
                            VStack {
                                Spacer()

                                AsyncImage(url: URL(string: photo.url)) { phase in
                                    switch phase {
                                    case .success(let image):
                                        image
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                    case .failure:
                                        VStack(spacing: 8) {
                                            Image(systemName: "photo.badge.exclamationmark")
                                                .font(.largeTitle)
                                                .foregroundColor(.brandRed)
                                            Text("Failed to load photo")
                                                .font(.caption)
                                                .foregroundColor(.lightGreyText)
                                        }
                                    case .empty:
                                        ProgressView()
                                            .tint(.white)
                                            .scaleEffect(1.2)
                                    @unknown default:
                                        EmptyView()
                                    }
                                }
                                .frame(maxWidth: .infinity, maxHeight: .infinity)

                                Spacer()
                            }
                            .tag(index)
                        }
                    }
                    .conditionalPageTabViewStyle()

                    // Left / Right Navigation Buttons
                    HStack {
                        if selectedIndex > 0 {
                            Button {
                                withAnimation {
                                    selectedIndex -= 1
                                }
                            } label: {
                                Image(systemName: "chevron.left.circle.fill")
                                    .font(.system(size: 36))
                                    .foregroundColor(.white.opacity(0.7))
                                    .padding()
                            }
                            .buttonStyle(.plain)
                        }

                        Spacer()

                        if selectedIndex < photos.count - 1 {
                            Button {
                                withAnimation {
                                    selectedIndex += 1
                                }
                            } label: {
                                Image(systemName: "chevron.right.circle.fill")
                                    .font(.system(size: 36))
                                    .foregroundColor(.white.opacity(0.7))
                                    .padding()
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 8)
                }
            }
        }
    }
}

