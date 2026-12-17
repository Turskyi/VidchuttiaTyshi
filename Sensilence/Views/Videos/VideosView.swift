import SwiftUI

struct VideosView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedVideo: Video?
    @State private var playingInlineVideoId: String?
    @State private var playerService = AudioPlayerService.shared
    @State private var langManager = LanguageManager.shared

    private let senseOfSilenceVideos = VideoCatalog.videos(for: .SENSE_OF_SILENCE)
    private let zigmundAfraidVideos = VideoCatalog.videos(for: .ZIGMUND_AFRAID)

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Group 1: Sense of Silence
                    VStack(alignment: .leading, spacing: 12) {
                        Text(verbatim: Band.SENSE_OF_SILENCE.displayName)
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.brandRed)
                            .padding(.horizontal, 16)

                        LazyVStack(spacing: 16) {
                            ForEach(senseOfSilenceVideos) { video in
                                videoCard(for: video)
                            }
                        }
                        .padding(.horizontal, 16)
                    }

                    // Group 2: Zigmund Afraid
                    VStack(alignment: .leading, spacing: 12) {
                        Text(verbatim: Band.ZIGMUND_AFRAID.displayName)
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.brandRed)
                            .padding(.horizontal, 16)

                        LazyVStack(spacing: 16) {
                            ForEach(zigmundAfraidVideos) { video in
                                videoCard(for: video)
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                }
                .padding(.vertical, 16)
                .frame(maxWidth: 720)
                .frame(maxWidth: .infinity)
                .padding(.bottom, 60)
            }
            .background(Color.black.ignoresSafeArea())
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
                ToolbarItem(placement: .principal) {
                    Text(verbatim: langManager.officialVideosTitle)
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
            }
            .onAppear {
                playerService.pause()
            }
            .sheet(item: $selectedVideo) { video in
                SingleVideoView(video: video)
            }
        }
    }

    @ViewBuilder
    private func videoCard(for video: Video) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            if playingInlineVideoId == video.id {
                YouTubeWebView(youtubeVideoId: video.youtubeVideoId)
                    .aspectRatio(16/9, contentMode: .fit)
                    .cornerRadius(12)
            } else {
                Button {
                    playerService.pause()
                    playingInlineVideoId = video.id
                } label: {
                    ZStack {
                        if let url = URL(string: video.thumbnailUrl) {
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
                        } else {
                            Color.darkCardBackground
                        }

                        // Gradient Overlay
                        LinearGradient(
                            colors: [.black.opacity(0.1), .black.opacity(0.6)],
                            startPoint: .top,
                            endPoint: .bottom
                        )

                        // Red Play Button Icon
                        ZStack {
                            Circle()
                                .fill(Color.brandRed)
                                .frame(width: 56, height: 56)
                                .shadow(color: .brandRed.opacity(0.5), radius: 8, x: 0, y: 4)

                            Image(systemName: "play.fill")
                                .font(.title2)
                                .foregroundColor(.white)
                                .offset(x: 2)
                        }
                    }
                    .aspectRatio(16/9, contentMode: .fill)
                    .frame(maxWidth: .infinity)
                    .clipped()
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.white.opacity(0.1), lineWidth: 1)
                    )
                }
                .buttonStyle(.plain)
            }

            Text(verbatim: video.title)
                .font(.headline)
                .foregroundColor(.white)
                .padding(.horizontal, 4)
        }
        .padding(12)
        .background(Color.darkCardBackground)
        .cornerRadius(16)
    }
}
