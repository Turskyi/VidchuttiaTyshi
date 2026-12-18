import SwiftUI

enum AppLanguage: String, CaseIterable, Identifiable {
    case uk = "uk"
    case en = "en"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .uk: return "Українська"
        case .en: return "English"
        }
    }
}

@Observable
final class LanguageManager: @unchecked Sendable {
    static let shared = LanguageManager()

    var currentLanguage: AppLanguage {
        didSet {
            UserDefaults(suiteName: "group.io.github.turskyi.Sensilence")?.set(currentLanguage.rawValue, forKey: "appLanguage")
            UserDefaults.standard.set(currentLanguage.rawValue, forKey: "appLanguage")
        }
    }

    private init() {
        // Default to Ukrainian (.uk)
        let saved = UserDefaults(suiteName: "group.io.github.turskyi.Sensilence")?.string(forKey: "appLanguage")
            ?? UserDefaults.standard.string(forKey: "appLanguage")
            ?? "uk"
        self.currentLanguage = AppLanguage(rawValue: saved) ?? .uk
    }

    func localizedAlbumTitle(slug: String, fallback: String) -> String {
        if currentLanguage == .uk {
            switch slug {
            case "vidchuttya-tyshi-lp": return "Відчуття.Тиші LP"
            case "crime": return "Злочин"
            case "zombi": return "Зомбі"
            case "bonus": return "Сингли"
            case "zigmund-afraid": return "Zigmund Afraid"
            default: return fallback
            }
        } else {
            switch slug {
            case "vidchuttya-tyshi-lp": return "Відчуття.Тиші LP (Sense.of.Silence LP)"
            case "crime": return "Злочин (Crime)"
            case "zombi": return "Zombie"
            case "bonus": return "Singles"
            case "zigmund-afraid": return "Zigmund Afraid"
            default: return fallback
            }
        }
    }

    func localizedSongTitle(_ title: String) -> String {
        if currentLanguage == .uk {
            if title == "Singles" || title == "Bonus Track" { return "Сингли" }
            return title
        }

        let englishTitles: [String: String] = [
            "Зима": "Зима (Winter)",
            "Noli Respicere": "Noli Respicere",
            "Востаннє": "Востаннє (Last time)",
            "Смак Мого Забуття": "Смак Мого Забуття (Taste of My Oblivion)",
            "Промені": "Промені (Rays)",
            "Безодня": "Безодня (Abyss)",
            "Не край": "Не край (Not the end)",
            "Знову Страх": "Знову Страх (Fear again)",
            "Навпіл": "Навпіл (In half)",
            "Зап'ястя": "Зап'ястя (Wrist)",
            "Падаю": "Падаю (Falling)",
            "Навесні": "Навесні (In the spring)",
            "Алєся (Пєсняри cover)": "Alesia (Pesniary cover)",
            "До Астарти": "To Astarta",
            "angelscream": "angelscream",
            "Зомбі (album version)": "Zombie (album version)",
            "Не хотів": "Не хотів (Did not want)",
            "Злочин": "Злочин (Crime)",
            "Зомбі": "Zombie",
            "Зомбі (aContrari Post-Apocalyptic Dubstep Mix)": "Zombie (aContrari Post-Apocalyptic Dubstep Mix)",
            "ゾンビ": "ゾンビ (Zombie)",
            "Зомбі (instrumental)": "Zombie (instrumental)",
            "Noli Respicere (Culturno rmx)": "Noli Respicere (Culturno rmx)",
            "Відлітай (demo)": "Відлітай (Fly away, demo)",
            "шепіт": "шепіт (whisper)",
            "Число ненависті": "Число ненависті (Hate number)",
            "Abroad": "Abroad",
            "Abroad (Retroflex Encoded)": "Abroad (Retroflex Encoded)",
            "Pleasure was mine (∞)": "Pleasure was mine (∞)",
            "Bonus Track": "Singles",
            "Сингли": "Singles"
        ]
        return englishTitles[title] ?? title
    }

    func trackCountString(_ count: Int) -> String {
        if currentLanguage == .uk {
            return "\(count) треків"
        } else {
            return count == 1 ? "1 track" : "\(count) tracks"
        }
    }

    var tabSensilence: String {
        currentLanguage == .uk ? "Відчуття.Тиші" : "Sense.Of.Silence"
    }

    var tabZigmund: String {
        "Zigmund Afraid"
    }

    var sectionAlbums: String {
        currentLanguage == .uk ? "Альбоми" : "Albums"
    }

    var aboutBandTitle: String {
        currentLanguage == .uk ? "Про гурт" : "About the Band"
    }

    var aboutHeaderTitle: String {
        currentLanguage == .uk ? "«Відчуття.Тиші»" : "«Відчуття.Тиші» (Sense.Of.Silence)"
    }

    var fanAppHeaderTitle: String {
        currentLanguage == .uk ? "Фан-застосунок" : "Фан-застосунок / Fan App"
    }

    var closeButton: String {
        currentLanguage == .uk ? "Закрити" : "Close"
    }

    var fanAppHeader: String {
        currentLanguage == .uk ? "Фан-застосунок" : "Fan Application"
    }

    var fanAppNotice: String {
        if currentLanguage == .uk {
            return "Цей застосунок створений для знайомства з творчістю гурту «Відчуття.Тиші» та проєкту Zigmund Afraid. Для найкращої якості звуку та фінансової підтримки гурту, будь ласка, слухайте нас на офіційних платформах:"
        } else {
            return "This app is created for getting familiar with the music of «Відчуття.Тиші» and Zigmund Afraid. For the best sound quality and to directly support the band, please listen on official platforms:"
        }
    }

    var bandHistoryHeader: String {
        currentLanguage == .uk ? "Історія гурту" : "Band History"
    }

    var bandHistorySummary: String {
        if currentLanguage == .uk {
            return "«Відчуття.Тиші» — український рок-гурт, створений 10 вересня 2004 року в Запоріжжі."
        } else {
            return "«Відчуття.Тиші» (Sense.Of.Silence) is a Ukrainian rock band formed in Zaporizhzhia on September 10, 2004."
        }
    }

    var bandHistoryDetail: String {
        if currentLanguage == .uk {
            return "Гурт заснували вокаліст Євген Довгий, барабанщик Дмитро Сандуленко та гітарист Семен Барабанов. У музиці гурту поєднуються інді-рокові балади й альтернативний рок із прогресивними експериментами; її ліричність контрастує з гучнішим, жорсткішим звучанням."
        } else {
            return "The band was formed by vocalist Yevhen Dovhyi, drummer Dmytro Sandulenko, and guitarist Semen Barabanov. Their music blends indie-rock ballads and alternative rock with progressive experimentation, contrasting delicate lyrics with a heavier, powerful sound."
        }
    }

    var officialLinksHeader: String {
        currentLanguage == .uk ? "Посилання" : "Official Links"
    }

    var officialWebsiteLabel: String {
        currentLanguage == .uk ? "Офіційний сайт гурту" : "Official band website"
    }

    var officialWebsiteDomain: String {
        "sensilence.com"
    }

    var officialWebsiteUrl: String {
        "https://sensilence.com"
    }

    var lyricsArchiveLabel: String {
        currentLanguage == .uk ? "Тексти пісень і караоке" : "Lyrics and karaoke archive"
    }

    var lyricsArchiveDomain: String {
        "vidchuttiatyshi.com"
    }

    var lyricsArchiveUrl: String {
        "https://vidchuttiatyshi.com"
    }

    var wikipediaLabel: String {
        currentLanguage == .uk ? "Вікіпедія" : "Wikipedia"
    }

    var wikipediaUrl: String {
        currentLanguage == .uk
            ? "https://uk.wikipedia.org/wiki/%D0%92%D1%96%D0%B4%D1%87%D1%83%D1%82%D1%82%D1%8F.%D0%A2%D0%B8%D1%88%D1%96"
            : "https://en.wikipedia.org/wiki/User:Turskyi/Vidchuttia.Tyshi"
    }

    var supportHeader: String {
        currentLanguage == .uk ? "Підтримка та Контакти" : "Support & Contacts"
    }

    var supportSubtext: String {
        if currentLanguage == .uk {
            return "Якщо у вас є запитання, пропозиції або знайшли помилку, зв'яжіться з розробником:"
        } else {
            return "If you have questions, feedback, or found an issue, contact the developer:"
        }
    }

    var supportButton: String {
        currentLanguage == .uk ? "Підтримка" : "Support"
    }

    var karaokeBadge: String {
        currentLanguage == .uk ? "КАРАОКЕ" : "KARAOKE"
    }

    var lyricsBadge: String {
        currentLanguage == .uk ? "ТЕКСТ" : "LYRICS"
    }

    var originalButton: String {
        currentLanguage == .uk ? "Оригінал" : "Original"
    }

    var karaokeButton: String {
        currentLanguage == .uk ? "Караоке" : "Karaoke"
    }

    var lyricsButton: String {
        currentLanguage == .uk ? "Текст пісні" : "Lyrics"
    }

    var noLyricsMessage: String {
        currentLanguage == .uk ? "Для цього треку немає тексту." : "No lyrics available for this track."
    }

    var lyricsTitle: String {
        currentLanguage == .uk ? "Текст пісні" : "Song Lyrics"
    }

    var autoScrollButton: String {
        currentLanguage == .uk ? "Автопрокручування" : "Auto-scrolling"
    }

    var resumeAutoScrollButton: String {
        currentLanguage == .uk ? "Відновити автопрокручування" : "Resume Auto-scrolling"
    }

    var errorTitle: String {
        currentLanguage == .uk ? "Помилка" : "Error"
    }

    var reportDeveloperButton: String {
        currentLanguage == .uk ? "Повідомити розробника" : "Report to Developer"
    }

    var unexpectedError: String {
        currentLanguage == .uk ? "Трапилась неочікувана помилка." : "An unexpected error occurred."
    }

    var zaSubtitle: String {
        if currentLanguage == .uk {
            return "Англомовний електронний/рок сайд-проєкт"
        } else {
            return "English-language electronic/rock side project"
        }
    }

    var officialVideosTitle: String {
        currentLanguage == .uk ? "Кліпи" : "Videos"
    }

    var videosTitle: String {
        currentLanguage == .uk ? "Відео" : "Videos"
    }

    var photosHeader: String {
        currentLanguage == .uk ? "Світлини гурту" : "Band Photos"
    }

    var photosSubtitle: String {
        currentLanguage == .uk ? "Архівні та концертні фото «Відчуття.Тиші»" : "Archive and live photos of Sense.Of.Silence"
    }

    func photoCountString(_ count: Int) -> String {
        currentLanguage == .uk ? "Усі світлини (\(count))" : "All photos (\(count))"
    }
}
