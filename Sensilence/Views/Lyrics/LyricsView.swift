import SwiftUI

struct LyricsView: View {
    let song: SongModel
    @Environment(\.dismiss) private var dismiss

    @AppStorage("lyricsFontSize") private var fontSize: Double = 18.0
    @State private var playerService = AudioPlayerService.shared
    @State private var isAutoScrollEnabled: Bool = true

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Header song info
                HStack(spacing: 12) {
                    if let coverUrl = song.resolvedCoverUrl, let url = URL(string: coverUrl) {
                        AsyncImage(url: url) { phase in
                            switch phase {
                            case .success(let image):
                                image.resizable().aspectRatio(contentMode: .fill)
                            default:
                                Color.darkCardBackground
                            }
                        }
                        .frame(width: 44, height: 44)
                        .cornerRadius(6)
                    }

                    VStack(alignment: .leading, spacing: 2) {
                        Text(song.title)
                            .font(.headline)
                            .foregroundColor(.white)
                            .lineLimit(1)

                        Text(song.band.displayName)
                            .font(.caption)
                            .foregroundColor(.lightGreyText)
                    }

                    Spacer()

                    if song.hasKaraoke {
                        Button {
                            playerService.toggleKaraoke()
                        } label: {
                            HStack(spacing: 4) {
                                Image(systemName: "mic.fill")
                                Text(playerService.isKaraokeMode ? "Караоке" : "Оригінал")
                            }
                            .font(.caption)
                            .fontWeight(.bold)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(playerService.isKaraokeMode ? Color.brandRed : Color.white.opacity(0.15))
                            .foregroundColor(.white)
                            .cornerRadius(6)
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Color.darkCardBackground)

                // Lyrics Content or Fallback Image
                if let lyrics = song.lyrics, !lyrics.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    ScrollViewReader { proxy in
                        ScrollView {
                            VStack(alignment: .leading, spacing: 12) {
                                Text(lyrics)
                                    .font(.system(size: fontSize, weight: .medium, design: .default))
                                    .foregroundColor(.white)
                                    .lineSpacing(6)
                                    .multilineTextAlignment(.leading)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .id("topLyrics")
                            }
                            .padding(24)
                        }
                        .onChange(of: playerService.currentTime) { _, newTime in
                            if isAutoScrollEnabled, playerService.duration > 0 {
                                // Best-effort smooth scroll approximation based on playback progress
                                let progress = newTime / playerService.duration
                                if progress > 0.05 {
                                    withAnimation(.smooth) {
                                        proxy.scrollTo("topLyrics", anchor: UnitPoint(x: 0, y: progress))
                                    }
                                }
                            }
                        }
                    }
                } else {
                    // Fallback to Cover Artwork if song has no lyrics
                    VStack(spacing: 20) {
                        Spacer()
                        if let coverUrl = song.resolvedCoverUrl, let url = URL(string: coverUrl) {
                            AsyncImage(url: url) { phase in
                                switch phase {
                                case .success(let image):
                                    image.resizable().aspectRatio(contentMode: .fill)
                                default:
                                    Color.darkCardBackground
                                }
                            }
                            .frame(width: 260, height: 260)
                            .cornerRadius(16)
                        }

                        Text("Для цього треку немає тексту.")
                            .font(.subheadline)
                            .foregroundColor(.lightGreyText)
                        Spacer()
                    }
                }

                // Bottom Toolbar (Font Size Controls)
                HStack {
                    Button {
                        if fontSize > 12 { fontSize -= 2 }
                    } label: {
                        HStack(spacing: 4) {
                            Text("A-")
                                .font(.headline)
                                .fontWeight(.bold)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.white.opacity(0.12))
                        .foregroundColor(.white)
                        .cornerRadius(6)
                    }

                    Spacer()

                    Text("\(Int(fontSize)) pt")
                        .font(.caption)
                        .foregroundColor(.lightGreyText)

                    Spacer()

                    Button {
                        if fontSize < 36 { fontSize += 2 }
                    } label: {
                        HStack(spacing: 4) {
                            Text("A+")
                                .font(.headline)
                                .fontWeight(.bold)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.white.opacity(0.12))
                        .foregroundColor(.white)
                        .cornerRadius(6)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .background(Color.darkCardBackground)
            }
            .background(Color.black.ignoresSafeArea())
            .navigationTitle("Текст пісні")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Закрити") {
                        dismiss()
                    }
                    .foregroundColor(.brandRed)
                }
            }
        }
    }
}
