import SwiftUI
import SwiftData

struct AlbumsListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(filter: #Predicate<AlbumModel> { $0.bandRaw == "SENSE_OF_SILENCE" }, sort: \.sortOrder)
    private var albums: [AlbumModel]

    @State private var showingAboutSheet = false
    @State private var langManager = LanguageManager.shared

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Header Action Row (Language Toggle & About Button)
                    HStack(spacing: 12) {
                        Button {
                            langManager.currentLanguage = langManager.currentLanguage == .uk ? .en : .uk
                        } label: {
                            Text(verbatim: langManager.currentLanguage == .uk ? "UA" : "EN")
                                .font(.subheadline.weight(.bold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(Color.brandRed)
                                .cornerRadius(8)
                        }
                        .buttonStyle(.plain)

                        Spacer()

                        Button {
                            showingAboutSheet = true
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: "info.circle.fill")
                                Text(verbatim: langManager.aboutBandTitle)
                            }
                            .font(.subheadline.weight(.semibold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(Color.white.opacity(0.12))
                            .cornerRadius(8)
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 12)

                    // Section Header Title
                    Text(verbatim: langManager.sectionAlbums)
                        .font(.footnote)
                        .fontWeight(.semibold)
                        .foregroundColor(.brandRed)
                        .padding(.horizontal, 16)

                    // Albums List Stack
                    LazyVStack(spacing: 12) {
                        ForEach(albums) { album in
                            NavigationLink(destination: AlbumDetailView(album: album)) {
                                AlbumRowView(album: album)
                            }
                            .buttonStyle(.plain)
                        }

                        // Empty spacer item at the bottom so the last item scrolls completely above the cradled FAB
                        Color.clear
                            .frame(height: 120)
                    }
                    .padding(.horizontal, 16)
                }
                .frame(maxWidth: 720)
                .frame(maxWidth: .infinity)
                .padding(.bottom, 60)
            }
            .background(Color.black.ignoresSafeArea())
            .conditionalNavigationBarTitleDisplayMode(.inline)
            .toolbar {
                // Principal Title: Strictly «Відчуття.Тиші» when UA, «Відчуття.Тиші» (Sense.Of.Silence) when EN
                ToolbarItem(placement: .principal) {
                    Text(verbatim: langManager.currentLanguage == .uk ? "«Відчуття.Тиші»" : "«Відчуття.Тиші» (Sense.Of.Silence)")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .minimumScaleFactor(0.7)
                        .lineLimit(1)
                }
            }
            .sheet(isPresented: $showingAboutSheet) {
                AboutView()
            }
            .refreshable {
                await APIClient.shared.syncCatalog(modelContext: modelContext)
            }
        }
    }
}

struct AlbumRowView: View {
    let album: AlbumModel
    @State private var langManager = LanguageManager.shared

    private let fallbackCoverURL = "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1"

    var body: some View {
        HStack(spacing: 16) {
            let coverStringToUse = (album.coverUrl != nil && !album.coverUrl!.isEmpty) ? album.coverUrl! : fallbackCoverURL
            if let url = URL(string: coverStringToUse) {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    default:
                        // Fallback image
                        AsyncImage(url: URL(string: fallbackCoverURL)!) { fallbackPhase in
                            switch fallbackPhase {
                            case .success(let fallbackImage):
                                fallbackImage.resizable().aspectRatio(contentMode: .fill)
                            default:
                                Color.darkCardBackground
                                    .overlay(Image(systemName: "music.note").foregroundColor(.brandRed))
                            }
                        }
                    }
                }
                .frame(width: 60, height: 60)
                .cornerRadius(8)
                .shadow(radius: 2)
            } else {
                Color.darkCardBackground
                    .frame(width: 60, height: 60)
                    .cornerRadius(8)
                    .overlay(Image(systemName: "music.note").foregroundColor(.brandRed))
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(verbatim: langManager.localizedAlbumTitle(slug: album.slug, fallback: album.title))
                    .font(.headline)
                    .foregroundColor(.white)

                if let songCount = album.songs?.count, songCount > 0 {
                    Text(verbatim: langManager.trackCountString(songCount))
                        .font(.caption)
                        .foregroundColor(.lightGreyText)
                }
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.subheadline.weight(.semibold))
                .foregroundColor(.white.opacity(0.4))
        }
        .padding(12)
        .background(Color.darkCardBackground)
        .cornerRadius(12)
    }
}
