import Foundation

struct Video: Identifiable, Hashable, Sendable {
    let id: String
    let title: String
    let band: Band
    let youtubeVideoId: String

    var youtubeUrl: String {
        "https://www.youtube.com/watch?v=\(youtubeVideoId)"
    }

    var embedUrl: String {
        "https://www.youtube-nocookie.com/embed/\(youtubeVideoId)"
    }

    var thumbnailUrl: String {
        "https://img.youtube.com/vi/\(youtubeVideoId)/hqdefault.jpg"
    }
}

struct VideoCatalog {
    static let allVideos: [Video] = [
        Video(id: "1", title: "«Навесні» (official video)", band: .SENSE_OF_SILENCE, youtubeVideoId: "OFyjjMAcnEI"),
        Video(id: "2", title: "«Зомбі» (official video)", band: .SENSE_OF_SILENCE, youtubeVideoId: "lJ2hAnzpEao"),
        Video(id: "3", title: "«ゾンビ» (Japanese version)", band: .SENSE_OF_SILENCE, youtubeVideoId: "jxNKNaM9rsA"),
        Video(id: "4", title: "Pleasure was mine (official video)", band: .ZIGMUND_AFRAID, youtubeVideoId: "qP3EHMQeFYM")
    ]

    static func videos(for band: Band) -> [Video] {
        allVideos.filter { $0.band == band }
    }

    static func video(forSongTitle title: String, band: Band) -> Video? {
        if band == .SENSE_OF_SILENCE {
            if title == "Навесні" { return allVideos[0] }
            if title == "Зомбі" || title == "Зомбі (album version)" { return allVideos[1] }
            if title == "ゾンビ" { return allVideos[2] }
        } else if band == .ZIGMUND_AFRAID {
            if title.hasPrefix("Pleasure was mine") { return allVideos[3] }
        }
        return nil
    }

    static func video(forSong song: SongModel) -> Video? {
        if let video = video(forSongTitle: song.title, band: song.band) {
            return video
        }
        if let ytid = song.resolvedYoutubeVideoId, !ytid.isEmpty {
            return Video(id: song.id, title: song.title, band: song.band, youtubeVideoId: ytid)
        }
        return nil
    }
}
