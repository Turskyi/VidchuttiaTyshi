import SwiftUI

struct MiniPlayerView: View {
    @State private var playerService = AudioPlayerService.shared
    @State private var langManager = LanguageManager.shared
    let onTap: () -> Void

    var body: some View {
        if let song = playerService.currentSong {
            HStack(spacing: 12) {
                // Cover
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
                    .frame(width: 42, height: 42)
                    .cornerRadius(6)
                } else {
                    Color.darkCardBackground
                        .frame(width: 42, height: 42)
                        .cornerRadius(6)
                }

                // Info
                VStack(alignment: .leading, spacing: 2) {
                    Text(verbatim: langManager.localizedSongTitle(song.title))
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .lineLimit(1)

                    HStack(spacing: 4) {
                        Text(verbatim: song.band.displayName)
                            .font(.caption)
                            .foregroundColor(.lightGreyText)

                        if playerService.isKaraokeMode {
                            Text(verbatim: "• \(langManager.karaokeBadge)")
                                .font(.caption2)
                                .fontWeight(.bold)
                                .foregroundColor(.brandRed)
                        }
                    }
                }

                Spacer()

                // Controls
                Button {
                    playerService.togglePlayPause()
                } label: {
                    Image(systemName: playerService.isPlaying ? "pause.fill" : "play.fill")
                        .font(.title3)
                        .foregroundColor(.white)
                        .frame(width: 36, height: 36)
                }

                Button {
                    playerService.nextSong()
                } label: {
                    Image(systemName: "forward.fill")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.8))
                        .frame(width: 36, height: 36)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.darkCardBackground)
            .cornerRadius(12)
            .shadow(color: .black.opacity(0.6), radius: 6, x: 0, y: -2)
            .contentShape(Rectangle())
            .onTapGesture {
                onTap()
            }
            .padding(.horizontal, 12)
        }
    }
}
