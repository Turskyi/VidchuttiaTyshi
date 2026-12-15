import Foundation
import SwiftData

enum Band: String, Codable, CaseIterable {
    case SENSE_OF_SILENCE
    case ZIGMUND_AFRAID

    var displayName: String {
        switch self {
        case .SENSE_OF_SILENCE:
            return "«Відчуття.Тиші»"
        case .ZIGMUND_AFRAID:
            return "Zigmund Afraid"
        }
    }
}

enum AlbumCategory: String, Codable {
    case SENSE_OF_SILENCE_LP
    case CRIME
    case ZOMBI
    case BONUS
    case ZIGMUND_AFRAID
}

@Model
final class AlbumModel: Identifiable, Codable {
    @Attribute(.unique) var id: String
    var slug: String
    var categoryRaw: String
    var title: String
    var bandRaw: String
    var coverUrl: String?
    var albumDescription: String?
    var sortOrder: Int

    @Relationship(deleteRule: .cascade, inverse: \SongModel.album)
    var songs: [SongModel]?

    var band: Band {
        Band(rawValue: bandRaw) ?? .SENSE_OF_SILENCE
    }

    var category: AlbumCategory {
        AlbumCategory(rawValue: categoryRaw) ?? .SENSE_OF_SILENCE_LP
    }

    init(id: String, slug: String, categoryRaw: String, title: String, bandRaw: String, coverUrl: String? = nil, albumDescription: String? = nil, sortOrder: Int = 0) {
        self.id = id
        self.slug = slug
        self.categoryRaw = categoryRaw
        self.title = title
        self.bandRaw = bandRaw
        self.coverUrl = coverUrl
        self.albumDescription = albumDescription
        self.sortOrder = sortOrder
    }

    enum CodingKeys: String, CodingKey {
        case id, slug, category, title, band, coverUrl, description, sortOrder, songs
    }

    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.slug = try container.decode(String.self, forKey: .slug)
        self.categoryRaw = try container.decode(String.self, forKey: .category)
        self.title = try container.decode(String.self, forKey: .title)
        self.bandRaw = try container.decode(String.self, forKey: .band)
        self.coverUrl = try container.decodeIfPresent(String.self, forKey: .coverUrl)
        self.albumDescription = try container.decodeIfPresent(String.self, forKey: .description)
        self.sortOrder = try container.decodeIfPresent(Int.self, forKey: .sortOrder) ?? 0
        self.songs = try container.decodeIfPresent([SongModel].self, forKey: .songs)
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(slug, forKey: .slug)
        try container.encode(categoryRaw, forKey: .category)
        try container.encode(title, forKey: .title)
        try container.encode(bandRaw, forKey: .band)
        try container.encodeIfPresent(coverUrl, forKey: .coverUrl)
        try container.encodeIfPresent(albumDescription, forKey: .description)
        try container.encode(sortOrder, forKey: .sortOrder)
        try container.encodeIfPresent(songs, forKey: .songs)
    }
}

@Model
final class SongModel: Identifiable, Codable {
    @Attribute(.unique) var id: String
    var title: String
    var trackNumber: Int
    var coverUrl: String?
    var audioUrl: String?
    var karaokeAudioUrl: String?
    var lyrics: String?
    var bandRaw: String
    var albumId: String?
    var videoUrl: String?
    var youtubeVideoId: String?

    var album: AlbumModel?

    var band: Band {
        Band(rawValue: bandRaw) ?? .SENSE_OF_SILENCE
    }

    var resolvedCoverUrl: String? {
        coverUrl ?? album?.coverUrl
    }

    var hasKaraoke: Bool {
        guard let url = karaokeAudioUrl?.trimmingCharacters(in: .whitespacesAndNewlines) else { return false }
        return !url.isEmpty
    }

    var hasLyrics: Bool {
        guard let l = lyrics?.trimmingCharacters(in: .whitespacesAndNewlines) else { return false }
        return !l.isEmpty
    }

    var hasVideo: Bool {
        if let ytid = resolvedYoutubeVideoId, !ytid.isEmpty { return true }
        return false
    }

    var resolvedYoutubeVideoId: String? {
        if let ytid = youtubeVideoId, !ytid.isEmpty {
            return ytid
        }
        if let v = VideoCatalog.video(forSongTitle: title, band: band) {
            return v.youtubeVideoId
        }
        if let url = videoUrl {
            if url.contains("v=") {
                return url.components(separatedBy: "v=").last?.components(separatedBy: "&").first
            } else if url.contains("youtu.be/") {
                return url.components(separatedBy: "youtu.be/").last?.components(separatedBy: "?").first
            } else if url.contains("embed/") {
                return url.components(separatedBy: "embed/").last?.components(separatedBy: "?").first
            }
        }
        return nil
    }

    init(id: String, title: String, trackNumber: Int, coverUrl: String? = nil, audioUrl: String? = nil, karaokeAudioUrl: String? = nil, lyrics: String? = nil, bandRaw: String, albumId: String? = nil, videoUrl: String? = nil, youtubeVideoId: String? = nil) {
        self.id = id
        self.title = title
        self.trackNumber = trackNumber
        self.coverUrl = coverUrl
        self.audioUrl = audioUrl
        self.karaokeAudioUrl = karaokeAudioUrl
        self.lyrics = lyrics
        self.bandRaw = bandRaw
        self.albumId = albumId
        self.videoUrl = videoUrl
        self.youtubeVideoId = youtubeVideoId
    }

    enum CodingKeys: String, CodingKey {
        case id, title, trackNumber, coverUrl, audioUrl, karaokeAudioUrl, lyrics, band, albumId, album, videoUrl, youtubeVideoId
    }

    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.title = try container.decode(String.self, forKey: .title)
        self.trackNumber = try container.decodeIfPresent(Int.self, forKey: .trackNumber) ?? 1
        self.coverUrl = try container.decodeIfPresent(String.self, forKey: .coverUrl)
        self.audioUrl = try container.decodeIfPresent(String.self, forKey: .audioUrl)
        self.karaokeAudioUrl = try container.decodeIfPresent(String.self, forKey: .karaokeAudioUrl)
        self.lyrics = try container.decodeIfPresent(String.self, forKey: .lyrics)
        self.bandRaw = try container.decode(String.self, forKey: .band)
        self.albumId = try container.decodeIfPresent(String.self, forKey: .albumId)
        self.album = try container.decodeIfPresent(AlbumModel.self, forKey: .album)
        self.videoUrl = try container.decodeIfPresent(String.self, forKey: .videoUrl)
        self.youtubeVideoId = try container.decodeIfPresent(String.self, forKey: .youtubeVideoId)
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(title, forKey: .title)
        try container.encode(trackNumber, forKey: .trackNumber)
        try container.encodeIfPresent(coverUrl, forKey: .coverUrl)
        try container.encodeIfPresent(audioUrl, forKey: .audioUrl)
        try container.encodeIfPresent(karaokeAudioUrl, forKey: .karaokeAudioUrl)
        try container.encodeIfPresent(lyrics, forKey: .lyrics)
        try container.encode(bandRaw, forKey: .band)
        try container.encodeIfPresent(albumId, forKey: .albumId)
        try container.encodeIfPresent(videoUrl, forKey: .videoUrl)
        try container.encodeIfPresent(youtubeVideoId, forKey: .youtubeVideoId)
    }
}
