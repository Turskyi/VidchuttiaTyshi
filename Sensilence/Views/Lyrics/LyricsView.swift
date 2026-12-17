import SwiftUI

struct LyricsView: View {
    let song: SongModel
    @Environment(\.dismiss) private var dismiss

    @AppStorage("lyricsFontSize") private var fontSize: Double = 18.0
    @State private var playerService = AudioPlayerService.shared
    @State private var langManager = LanguageManager.shared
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
                        Text(verbatim: langManager.localizedSongTitle(song.title))
                            .font(.headline)
                            .foregroundColor(.white)
                            .lineLimit(1)

                        Text(verbatim: song.band.displayName)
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
                                Text(verbatim: playerService.isKaraokeMode ? langManager.karaokeButton : langManager.originalButton)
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
                        ZStack(alignment: .bottom) {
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
                                .frame(maxWidth: 720)
                                .frame(maxWidth: .infinity)
                            }
                            .simultaneousGesture(
                                DragGesture(minimumDistance: 5)
                                    .onChanged { _ in
                                        if isAutoScrollEnabled {
                                            isAutoScrollEnabled = false
                                        }
                                    }
                            )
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

                            if !isAutoScrollEnabled {
                                Button {
                                    isAutoScrollEnabled = true
                                    if playerService.duration > 0 {
                                        let progress = playerService.currentTime / playerService.duration
                                        withAnimation(.smooth) {
                                            proxy.scrollTo("topLyrics", anchor: UnitPoint(x: 0, y: progress))
                                        }
                                    }
                                } label: {
                                    HStack(spacing: 6) {
                                        Image(systemName: "arrow.down.circle.fill")
                                        Text(verbatim: langManager.resumeAutoScrollButton)
                                    }
                                    .font(.caption)
                                    .fontWeight(.bold)
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 8)
                                    .background(Color.brandRed)
                                    .foregroundColor(.white)
                                    .cornerRadius(20)
                                    .shadow(color: .black.opacity(0.4), radius: 6, x: 0, y: 3)
                                }
                                .padding(.bottom, 16)
                                .transition(.move(edge: .bottom).combined(with: .opacity))
                            }
                        }
                        .animation(.easeInOut(duration: 0.25), value: isAutoScrollEnabled)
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

                        Text(verbatim: langManager.noLyricsMessage)
                            .font(.subheadline)
                            .foregroundColor(.lightGreyText)
                        Spacer()
                    }
                }

                // Bottom Toolbar (Font Size Controls & Auto-scroll Toggle)
                HStack {
                    HStack(spacing: 8) {
                        Button {
                            if fontSize > 12 { fontSize -= 2 }
                        } label: {
                            Text(verbatim: "A-")
                                .font(.headline)
                                .fontWeight(.bold)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.white.opacity(0.12))
                                .foregroundColor(.white)
                                .cornerRadius(6)
                        }

                        Text(verbatim: "\(Int(fontSize)) pt")
                            .font(.caption)
                            .foregroundColor(.lightGreyText)
                            .frame(minWidth: 40)

                        Button {
                            if fontSize < 36 { fontSize += 2 }
                        } label: {
                            Text(verbatim: "A+")
                                .font(.headline)
                                .fontWeight(.bold)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.white.opacity(0.12))
                                .foregroundColor(.white)
                                .cornerRadius(6)
                        }
                    }

                    Spacer()

                    if let lyrics = song.lyrics, !lyrics.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        Button {
                            isAutoScrollEnabled.toggle()
                        } label: {
                            HStack(spacing: 4) {
                                Image(systemName: isAutoScrollEnabled ? "arrow.down.circle.fill" : "arrow.down.circle")
                                Text(verbatim: langManager.autoScrollButton)
                            }
                            .font(.caption)
                            .fontWeight(.bold)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(isAutoScrollEnabled ? Color.brandRed.opacity(0.8) : Color.white.opacity(0.12))
                            .foregroundColor(.white)
                            .cornerRadius(6)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .background(Color.darkCardBackground)
            }
            .background(Color.black.ignoresSafeArea())
            .navigationTitle(langManager.lyricsTitle)
            .conditionalNavigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button {
                        dismiss()
                    } label: {
                        Text(verbatim: langManager.closeButton)
                    }
                    .foregroundColor(.brandRed)
                }
            }
        }
    }
}
