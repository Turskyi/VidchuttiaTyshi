import SwiftUI

struct SingleVideoView: View {
    let video: Video
    @Environment(\.dismiss) private var dismiss
    @State private var playerService = AudioPlayerService.shared

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                YouTubeWebView(youtubeVideoId: video.youtubeVideoId)
                    .aspectRatio(16/9, contentMode: .fit)
                    .cornerRadius(12)
                    .padding(.horizontal, 16)
                    .padding(.top, 20)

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
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(verbatim: video.title)
                        .font(.headline)
                        .foregroundColor(.white)
                        .lineLimit(1)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title3)
                            .foregroundColor(.white.opacity(0.8))
                    }
                }
            }
            .onAppear {
                playerService.pause()
            }
        }
    }
}
