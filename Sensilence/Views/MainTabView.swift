import SwiftUI
import SwiftData

struct MainTabView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var selectedTab: Int = 0
    @State private var showingFullPlayer: Bool = false
    @State private var playerService = AudioPlayerService.shared
    @State private var langManager = LanguageManager.shared

    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $selectedTab) {
                AlbumsListView()
                    .tabItem {
                        Label(langManager.tabSensilence, systemImage: "music.note.list")
                    }
                    .tag(0)

                ZigmundAfraidView()
                    .tabItem {
                        Label("Zigmund Afraid", systemImage: "guitars.fill")
                    }
                    .tag(1)
            }
            .tint(.brandRed)

            // Pinned Mini Player
            if playerService.currentSong != nil {
                MiniPlayerView {
                    showingFullPlayer = true
                }
                .padding(.bottom, 50) // Above tab bar
            }
        }
        .fullScreenCover(isPresented: $showingFullPlayer) {
            FullPlayerView()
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
