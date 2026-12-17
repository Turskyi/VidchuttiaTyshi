import SwiftUI

struct SingleVideoView: View {
    let video: Video
    @Environment(\.dismiss) private var dismiss
    @State private var playerService = AudioPlayerService.shared
    @State private var langManager = LanguageManager.shared

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Top close bar for guaranteed visibility on Mac and iOS
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Text(verbatim: langManager.closeButton)
                            .font(.subheadline.weight(.semibold))
                            .foregroundColor(.brandRed)
                    }
                    .buttonStyle(.plain)

                    Spacer()

                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title3)
                            .foregroundColor(.white.opacity(0.8))
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)

                YouTubeWebView(youtubeVideoId: video.youtubeVideoId)
                    .aspectRatio(16/9, contentMode: .fit)
                    .cornerRadius(12)
                    .padding(.horizontal, 16)
                    .padding(.top, 12)

                VStack(alignment: .leading, spacing: 8) {
                    Text(verbatim: video.title)
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text(verbatim: video.band.displayName)
                        .font(.subheadline)
                        .foregroundColor(.brandRed)
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)

                Spacer()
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
                    Text(verbatim: video.title)
                        .font(.headline)
                        .foregroundColor(.white)
                        .lineLimit(1)
                }
            }
            .onAppear {
                playerService.pause()
            }
        }
    }
}
