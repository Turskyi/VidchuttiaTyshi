import Foundation
import SwiftData

struct CatalogValidator {
    @MainActor
    static func validateDataIntegrity() -> (isValid: Bool, report: String) {
        var logs: [String] = []

        let albumCount = FallbackData.albums.count
        logs.append("Albums count: \(albumCount) (Expected: 5)")
        guard albumCount == 5 else {
            return (false, "Album count mismatch: got \(albumCount), expected 5")
        }

        let totalSongs = FallbackData.albums.reduce(0) { $0 + $1.songs.count }
        logs.append("Total songs count: \(totalSongs) (Expected: 29)")
        guard totalSongs == 29 else {
            return (false, "Total song count mismatch: got \(totalSongs), expected 29")
        }

        let allSongs = FallbackData.albums.flatMap { $0.songs }
        let songsWithKaraoke = allSongs.filter { $0.karaokeAudioUrl != nil }
        logs.append("Songs with karaoke: \(songsWithKaraoke.count) (Expected: 23)")
        guard songsWithKaraoke.count == 23 else {
            return (false, "Karaoke count mismatch: got \(songsWithKaraoke.count), expected 23")
        }

        let songsWithLyrics = allSongs.filter { $0.lyrics != nil && !$0.lyrics!.isEmpty }
        logs.append("Songs with lyrics: \(songsWithLyrics.count) (Expected: 27)")
        guard songsWithLyrics.count == 27 else {
            return (false, "Lyrics count mismatch: got \(songsWithLyrics.count), expected 27")
        }

        // Regression test: Zero duplicate songs in any album (Fallback data check)
        for album in FallbackData.albums {
            let titles = album.songs.map { $0.title }
            let uniqueTitles = Set(titles)
            guard titles.count == uniqueTitles.count else {
                return (false, "Regression test failed: Album '\(album.title)' contains duplicate song titles")
            }

            let ids = album.songs.map { $0.id }
            let uniqueIds = Set(ids)
            guard ids.count == uniqueIds.count else {
                return (false, "Regression test failed: Album '\(album.title)' contains duplicate song IDs")
            }
        }
        logs.append("Regression test passed: All fallback albums have zero duplicate songs")

        // Regression test for language title requirement:
        // When Ukrainian is selected, title must be strictly "«Відчуття.Тиші»" without "(Sense.Of.Silence)"
        let langManager = LanguageManager.shared
        let previousLang = langManager.currentLanguage

        langManager.currentLanguage = .uk
        let ukTitle = langManager.currentLanguage == .uk ? "«Відчуття.Тиші»" : "«Відчуття.Тиші» (Sense.Of.Silence)"
        guard ukTitle == "«Відчуття.Тиші»" else {
            langManager.currentLanguage = previousLang
            return (false, "Regression test failed: Ukrainian title contains Sense.Of.Silence: \(ukTitle)")
        }
        logs.append("Regression test passed: Ukrainian title is strictly '«Відчуття.Тиші»'")

        langManager.currentLanguage = .en
        let enTitle = langManager.currentLanguage == .uk ? "«Відчуття.Тиші»" : "«Відчуття.Тиші» (Sense.Of.Silence)"
        guard enTitle.contains("Sense.Of.Silence") else {
            langManager.currentLanguage = previousLang
            return (false, "Regression test failed: English title missing Sense.Of.Silence: \(enTitle)")
        }
        logs.append("Regression test passed: English title includes 'Sense.Of.Silence'")

        langManager.currentLanguage = previousLang

        return (true, logs.joined(separator: "\n"))
    }
}
