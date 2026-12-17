import SwiftUI

struct AlbumDetailView: View {
    let album: AlbumModel
    @State private var langManager = LanguageManager.shared

    private let fallbackCoverURL = "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1"

    private var sortedSongs: [SongModel] {
        (album.songs ?? []).sorted(by: { $0.trackNumber < $1.trackNumber })
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Header
                VStack(spacing: 12) {
                    let coverStringToUse = (album.coverUrl != nil && !album.coverUrl!.isEmpty) ? album.coverUrl! : fallbackCoverURL
                    if let url = URL(string: coverStringToUse) {
                        AsyncImage(url: url) { phase in
                            switch phase {
                            case .success(let image):
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                            default:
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
                        .frame(width: 180, height: 180)
                        .cornerRadius(12)
                        .shadow(color: .black.opacity(0.8), radius: 8, x: 0, y: 4)
                    }

                    Text(verbatim: langManager.localizedAlbumTitle(slug: album.slug, fallback: album.title))
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)

                    Text(verbatim: "\(album.band.displayName) • \(langManager.trackCountString(sortedSongs.count))")
                        .font(.subheadline)
                        .foregroundColor(.lightGreyText)
                }
                .padding(.top, 10)

                // Track List
                LazyVStack(spacing: 8) {
                    ForEach(sortedSongs) { song in
                        SongRowView(song: song, playlist: sortedSongs)
                    }

                    // Empty spacer item at the bottom of the list so the last track can scroll completely above the cradled FAB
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
    }
}

struct SongRowView: View {
    let song: SongModel
    let playlist: [SongModel]

    @State private var playerService = AudioPlayerService.shared
    @State private var langManager = LanguageManager.shared
    @State private var showingVideoSheet = false

    var isCurrentSong: Bool {
        playerService.currentSong?.id == song.id
    }

    var body: some View {
        HStack(spacing: 12) {
            Button {
                playerService.playSong(song, in: playlist)
            } label: {
                HStack(spacing: 12) {
                    Text("\(song.trackNumber)")
                        .font(.subheadline)
                        .fontWeight(.bold)
                        .foregroundColor(isCurrentSong ? .brandRed : .lightGreyText)
                        .frame(width: 24, alignment: .center)

                    if let coverUrl = song.resolvedCoverUrl, let url = URL(string: coverUrl) {
                        AsyncImage(url: url) { phase in
                            switch phase {
                            case .success(let image):
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                            default:
                                Color.darkCardBackground
                            }
                        }
                        .frame(width: 44, height: 44)
                        .cornerRadius(6)
                    }

                    VStack(alignment: .leading, spacing: 3) {
                        Text(verbatim: langManager.localizedSongTitle(song.title))
                            .font(.body)
                            .fontWeight(isCurrentSong ? .bold : .medium)
                            .foregroundColor(isCurrentSong ? .brandRed : .white)
                            .lineLimit(1)

                        HStack(spacing: 6) {
                            if song.hasKaraoke {
                                Text(verbatim: langManager.karaokeBadge)
                                    .font(.caption2)
                                    .fontWeight(.bold)
                                    .padding(.horizontal, 5)
                                    .padding(.vertical, 2)
                                    .background(Color.brandRed.opacity(0.8))
                                    .foregroundColor(.white)
                                    .cornerRadius(4)
                            }

                            if song.hasLyrics {
                                Text(verbatim: langManager.lyricsBadge)
                                    .font(.caption2)
                                    .fontWeight(.semibold)
                                    .padding(.horizontal, 5)
                                    .padding(.vertical, 2)
                                    .background(Color.white.opacity(0.15))
                                    .foregroundColor(.white)
                                    .cornerRadius(4)
                            }
                        }
                    }

                    Spacer()
                }
            }
            .buttonStyle(.plain)

            if song.hasVideo, let video = VideoCatalog.video(forSongTitle: song.title, band: song.band) {
                Button {
                    playerService.pause()
                    showingVideoSheet = true
                } label: {
                    Image(systemName: "play.tv.fill")
                        .font(.title3)
                        .foregroundColor(.brandRed)
                        .padding(4)
                }
                .buttonStyle(.plain)
                .sheet(isPresented: $showingVideoSheet) {
                    SingleVideoView(video: video)
                }
            }

            Button {
                playerService.playSong(song, in: playlist)
            } label: {
                Image(systemName: isCurrentSong && playerService.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                    .font(.title2)
                    .foregroundColor(isCurrentSong ? .brandRed : .white.opacity(0.8))
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 12)
        .background(isCurrentSong ? Color.brandRed.opacity(0.12) : Color.darkCardBackground)
        .cornerRadius(10)
    }
}
