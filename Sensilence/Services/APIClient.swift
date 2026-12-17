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
            let existingAlbum = (try? modelContext.fetch(fetchDescriptor))?.first

            let albumModel: AlbumModel
            if let existingAlbum = existingAlbum {
                albumModel = existingAlbum
                albumModel.slug = fbAlbum.slug
                albumModel.categoryRaw = fbAlbum.category.rawValue
                albumModel.title = fbAlbum.title
                albumModel.bandRaw = fbAlbum.band.rawValue
                albumModel.coverUrl = fbAlbum.coverUrl
                albumModel.sortOrder = fbAlbum.sortOrder
            } else {
                albumModel = AlbumModel(
                    id: fbAlbum.id,
                    slug: fbAlbum.slug,
                    categoryRaw: fbAlbum.category.rawValue,
                    title: fbAlbum.title,
                    bandRaw: fbAlbum.band.rawValue,
                    coverUrl: fbAlbum.coverUrl,
                    sortOrder: fbAlbum.sortOrder
                )
                modelContext.insert(albumModel)
            }

            var seenTrackNumbers = Set<Int>()
            var seenTitles = Set<String>()

            for fbSong in fbAlbum.songs.sorted(by: { $0.trackNumber < $1.trackNumber }) {
                let titleKey = fbSong.title.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
                let songId = fbSong.id
                let fetchSong = FetchDescriptor<SongModel>(predicate: #Predicate { $0.id == songId })
                let existingSong = (try? modelContext.fetch(fetchSong))?.first

                if let existingSong = existingSong {
                    if existingSong.karaokeAudioUrl != fbSong.karaokeAudioUrl {
                        existingSong.karaokeAudioUrl = fbSong.karaokeAudioUrl
                    }
                    if existingSong.audioUrl != fbSong.audioUrl {
                        existingSong.audioUrl = fbSong.audioUrl
                    }
                    if existingSong.lyrics != fbSong.lyrics {
                        existingSong.lyrics = fbSong.lyrics
                    }
                    if existingSong.coverUrl != fbSong.coverUrl {
                        existingSong.coverUrl = fbSong.coverUrl
                    }
                    if existingSong.videoUrl != fbSong.videoUrl && fbSong.videoUrl != nil {
                        existingSong.videoUrl = fbSong.videoUrl
                    }
                    if existingSong.youtubeVideoId != fbSong.youtubeVideoId && fbSong.youtubeVideoId != nil {
                        existingSong.youtubeVideoId = fbSong.youtubeVideoId
                    }
                    if existingSong.album == nil {
                        existingSong.album = albumModel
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
        try? modelContext.save()
    }
}
