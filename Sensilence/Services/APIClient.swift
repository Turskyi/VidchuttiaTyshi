import Foundation
import SwiftData

@MainActor
final class APIClient {
    static let shared = APIClient()

    private init() {}

    func syncCatalog(modelContext: ModelContext) async {
        // Use clean curated master catalog to ensure absolute data integrity and zero duplication
        populateFallbackDataIfNeeded(modelContext: modelContext)
    }

    func populateFallbackDataIfNeeded(modelContext: ModelContext) {
        for fbAlbum in FallbackData.albums {
            let albumId = fbAlbum.id
            let fetchDescriptor = FetchDescriptor<AlbumModel>(predicate: #Predicate { $0.id == albumId })
            let existing = (try? modelContext.fetch(fetchDescriptor))?.first

            if existing == nil {
                let albumModel = AlbumModel(
                    id: fbAlbum.id,
                    slug: fbAlbum.slug,
                    categoryRaw: fbAlbum.category.rawValue,
                    title: fbAlbum.title,
                    bandRaw: fbAlbum.band.rawValue,
                    coverUrl: fbAlbum.coverUrl,
                    sortOrder: fbAlbum.sortOrder
                )
                modelContext.insert(albumModel)

                var seenTrackNumbers = Set<Int>()
                var seenTitles = Set<String>()

                for fbSong in fbAlbum.songs.sorted(by: { $0.trackNumber < $1.trackNumber }) {
                    let titleKey = fbSong.title.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
                    let songId = fbSong.id
                    let fetchSong = FetchDescriptor<SongModel>(predicate: #Predicate { $0.id == songId })
                    let existingSong = (try? modelContext.fetch(fetchSong))?.first

                    if let existingSong = existingSong {
                        if existingSong.videoUrl == nil && fbSong.videoUrl != nil {
                            existingSong.videoUrl = fbSong.videoUrl
                        }
                        if existingSong.youtubeVideoId == nil && fbSong.youtubeVideoId != nil {
                            existingSong.youtubeVideoId = fbSong.youtubeVideoId
                        }
                    } else if !seenTrackNumbers.contains(fbSong.trackNumber) && !seenTitles.contains(titleKey) {
                        seenTrackNumbers.insert(fbSong.trackNumber)
                        seenTitles.insert(titleKey)

                        let songModel = SongModel(
                            id: fbSong.id,
                            title: fbSong.title,
                            trackNumber: fbSong.trackNumber,
                            coverUrl: fbSong.coverUrl,
                            audioUrl: fbSong.audioUrl,
                            karaokeAudioUrl: fbSong.karaokeAudioUrl,
                            lyrics: fbSong.lyrics,
                            bandRaw: fbSong.band.rawValue,
                            albumId: fbAlbum.id,
                            videoUrl: fbSong.videoUrl,
                            youtubeVideoId: fbSong.youtubeVideoId
                        )
                        songModel.album = albumModel
                        modelContext.insert(songModel)
                    }
                }
            }
        }
        try? modelContext.save()
    }
}
