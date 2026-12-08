import SwiftUI

struct MainTabView: View {
    @State private var selectedTab: Int = 0
    @State private var showingFullPlayer: Bool = false
    @State private var playerService = AudioPlayerService.shared

    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $selectedTab) {
                AlbumsListView()
                    .tabItem {
                        Label("Відчуття.Тиші", systemImage: "music.note.list")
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
    }
}
