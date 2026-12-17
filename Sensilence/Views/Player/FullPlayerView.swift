import SwiftUI

struct FullPlayerView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var playerService = AudioPlayerService.shared
    @State private var langManager = LanguageManager.shared
    @State private var showingLyrics = false
    @State private var showingVideoSheet = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 24) {
                // Top bar with dismiss chevron
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.down")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .padding(10)
                            .background(Color.white.opacity(0.1))
                            .clipShape(Circle())
                    }
                    Spacer()
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)

                Spacer()

                if let song = playerService.currentSong {
                    VStack(spacing: 20) {
                        // Album Artwork fitted by height preserving aspect ratio (no cropping)
                        if let coverUrl = song.resolvedCoverUrl, let url = URL(string: coverUrl) {
                            AsyncImage(url: url) { phase in
                                switch phase {
                                case .success(let image):
                                    image
                                        .resizable()
                                        .interpolation(.high)
                                        .antialiased(true)
                                        .aspectRatio(contentMode: .fit)
                                default:
                                    Color.darkCardBackground
                                        .overlay(Image(systemName: "music.note").font(.largeTitle).foregroundColor(.brandRed))
                                }
                            }
                            .frame(height: 280)
                            .cornerRadius(16)
                            .shadow(color: .black.opacity(0.8), radius: 12, x: 0, y: 6)
                        }

                        // Song Details
                        VStack(spacing: 6) {
                            Text(verbatim: langManager.localizedSongTitle(song.title))
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .multilineTextAlignment(.center)

                            let albumTitle = song.album != nil ? langManager.localizedAlbumTitle(slug: song.album!.slug, fallback: song.album!.title) : ""
                            Text(verbatim: "\(song.band.displayName)\(song.album != nil ? " — \(albumTitle)" : "")")
                                .font(.subheadline)
                                .foregroundColor(.lightGreyText)
                                .multilineTextAlignment(.center)
                        }
                        .padding(.horizontal, 24)

                        // Karaoke Toggle Segment (CRITICAL REQUIREMENT)
                        if song.hasKaraoke {
                            HStack(spacing: 0) {
                                Button {
                                    if playerService.isKaraokeMode {
                                        playerService.toggleKaraoke()
                                    }
                                } label: {
                                    Text(verbatim: langManager.originalButton)
                                        .font(.subheadline)
                                        .fontWeight(.semibold)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 8)
                                        .background(!playerService.isKaraokeMode ? Color.brandRed : Color.clear)
                                        .foregroundColor(.white)
                                }

                                Button {
                                    if !playerService.isKaraokeMode {
                                        playerService.toggleKaraoke()
                                    }
                                } label: {
                                    HStack(spacing: 4) {
                                        Image(systemName: "mic.fill")
                                        Text(verbatim: langManager.karaokeButton)
                                    }
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 8)
                                    .background(playerService.isKaraokeMode ? Color.brandRed : Color.clear)
                                    .foregroundColor(.white)
                                }
                            }
                            .background(Color.white.opacity(0.12))
                            .cornerRadius(22)
                            .frame(width: 260)
                            .padding(.vertical, 4)
                        }

                        // Progress Slider
                        VStack(spacing: 6) {
                            Slider(
                                value: Binding(
                                    get: { playerService.currentTime },
                                    set: { newValue in playerService.seek(to: newValue) }
                                ),
                                in: 0...(playerService.duration > 0 ? playerService.duration : 1.0)
                            )
                            .accentColor(.brandRed)

                            HStack {
                                Text(verbatim: formatTime(playerService.currentTime))
                                Spacer()
                                Text(verbatim: formatTime(playerService.duration))
                            }
                            .font(.caption)
                            .foregroundColor(.lightGreyText)
                        }
                        .padding(.horizontal, 24)

                        // Playback Controls
                        HStack(spacing: 32) {
                            Button {
                                playerService.shuffleEnabled.toggle()
                            } label: {
                                Image(systemName: "shuffle")
                                    .font(.title3)
                                    .foregroundColor(playerService.shuffleEnabled ? .brandRed : .white.opacity(0.6))
                            }

                            Button {
                                playerService.previousSong()
                            } label: {
                                Image(systemName: "backward.fill")
                                    .font(.title)
                                    .foregroundColor(.white)
                            }

                            Button {
                                playerService.togglePlayPause()
                            } label: {
                                Image(systemName: playerService.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                                    .font(.system(size: 64))
                                    .foregroundColor(.brandRed)
                            }

                            Button {
                                playerService.nextSong()
                            } label: {
                                Image(systemName: "forward.fill")
                                    .font(.title)
                                    .foregroundColor(.white)
                            }

                            Button {
                                cycleRepeatMode()
                            } label: {
                                Image(systemName: repeatIconName)
                                    .font(.title3)
                                    .foregroundColor(playerService.repeatMode != .off ? .brandRed : .white.opacity(0.6))
                            }
                        }
                        .padding(.top, 8)

                        // Action Buttons (Lyrics & Video)
                        if song.hasLyrics || song.hasVideo {
                            HStack(spacing: 12) {
                                if song.hasLyrics {
                                    Button {
                                        showingLyrics = true
                                    } label: {
                                        HStack(spacing: 6) {
                                            Image(systemName: "text.quote")
                                            Text(verbatim: langManager.lyricsButton)
                                        }
                                        .font(.subheadline.weight(.semibold))
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 10)
                                        .background(Color.white.opacity(0.15))
                                        .cornerRadius(20)
                                    }
                                }

                                if song.hasVideo, let video = VideoCatalog.video(forSong: song) {
                                    Button {
                                        playerService.pause()
                                        showingVideoSheet = true
                                    } label: {
                                        HStack(spacing: 6) {
                                            Image(systemName: "play.tv.fill")
                                            Text(verbatim: langManager.currentLanguage == .uk ? "Відео" : "Video")
                                        }
                                        .font(.subheadline.weight(.semibold))
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 10)
                                        .background(Color.brandRed)
                                        .cornerRadius(20)
                                    }
                                }
                            }
                            .padding(.top, 10)
                        }
                    }
                }

                Spacer()
            }
        }
        .sheet(isPresented: $showingLyrics) {
            if let song = playerService.currentSong {
                LyricsView(song: song)
            }
        }
        .sheet(isPresented: $showingVideoSheet) {
            if let song = playerService.currentSong, let video = VideoCatalog.video(forSong: song) {
                SingleVideoView(video: video)
            }
        }
    }

    private var repeatIconName: String {
        switch playerService.repeatMode {
        case .off, .all: return "repeat"
        case .one: return "repeat.1"
        }
    }

    private func cycleRepeatMode() {
        switch playerService.repeatMode {
        case .off: playerService.repeatMode = .all
        case .all: playerService.repeatMode = .one
        case .one: playerService.repeatMode = .off
        }
    }

    private func formatTime(_ seconds: Double) -> String {
        guard seconds.isFinite && seconds >= 0 else { return "0:00" }
        let mins = Int(seconds) / 60
        let secs = Int(seconds) % 60
        return String(format: "%d:%02d", mins, secs)
    }
}
