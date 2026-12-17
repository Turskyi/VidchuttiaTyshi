import SwiftUI
import SwiftData

struct MainTabView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var selectedTab: Int = 0
    @State private var showingFullPlayer: Bool = false
    @State private var showingVideosSheet: Bool = false
    @State private var playerService = AudioPlayerService.shared
    @State private var langManager = LanguageManager.shared

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case 0:
                    AlbumsListView()
                case 1:
                    ZigmundAfraidView()
                default:
                    AlbumsListView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            VStack(spacing: 0) {
                // Pinned Mini Player (if a song is playing)
                if playerService.currentSong != nil {
                    MiniPlayerView {
                        showingFullPlayer = true
                    }
                    .padding(.horizontal, 12)
                    .padding(.bottom, 8)
                }

                // Custom Cradled Notch Tab Bar
                CradledTabBarView(
                    selectedTab: $selectedTab,
                    onFabTap: {
                        showingVideosSheet = true
                    }
                )
            }
        }
        .ignoresSafeArea(.keyboard, edges: .bottom)
        .conditionalFullScreenCover(isPresented: $showingFullPlayer) {
            FullPlayerView()
        }
        .sheet(isPresented: $showingVideosSheet) {
            VideosView()
        }
        .errorAlert(isPresented: $playerService.showErrorAlert, message: playerService.playbackError)
        .onOpenURL(perform: openWidgetSong)
    }

    private func openWidgetSong(from url: URL) {
        guard url.scheme == "sensilence", url.host == "play" else { return }
        guard let components = URLComponents(url: url, resolvingAgainstBaseURL: false),
              let albumSlug = components.queryItems?.first(where: { $0.name == "album" })?.value,
              let songTitle = components.queryItems?.first(where: { $0.name == "song" })?.value else {
            playerService.handlePlaybackError("The widget link does not contain a valid song.")
            return
        }

        let albumDescriptor = FetchDescriptor<AlbumModel>(
            predicate: #Predicate { $0.slug == albumSlug }
        )

        do {
            guard let album = try modelContext.fetch(albumDescriptor).first else {
                playerService.handlePlaybackError("The album '\(albumSlug)' from the widget was not found.")
                return
            }

            let playlist = (album.songs ?? []).sorted { $0.trackNumber < $1.trackNumber }
            guard let song = playlist.first(where: { $0.title == songTitle }) else {
                playerService.handlePlaybackError("The song '\(songTitle)' from the widget was not found.")
                return
            }

            selectedTab = album.category == .ZIGMUND_AFRAID ? 1 : 0
            playerService.playSong(song, in: playlist)
            showingFullPlayer = true
        } catch {
            playerService.handlePlaybackError("Unable to open the widget song: \(error.localizedDescription)")
        }
    }
}
