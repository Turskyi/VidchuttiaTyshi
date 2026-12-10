import AppIntents
import SwiftUI
import WidgetKit

private struct LyricQuote: Hashable {
    let text: String
    let songTitle: String
    let albumTitle: String
    let albumSlug: String

    var appURL: URL? {
        var components = URLComponents()
        components.scheme = "sensilence"
        components.host = "play"
        components.queryItems = [
            URLQueryItem(name: "album", value: albumSlug),
            URLQueryItem(name: "song", value: songTitle),
        ]
        return components.url
    }
}

private enum LyricQuoteCatalog {
    static let quotes = [
        LyricQuote(
            text: "Барвисті бліки на волоссі\nРозмокнуть, зникнуть, не збудуться.\nПапером потоки каламутності,",
            songTitle: "Зима",
            albumTitle: "Відчуття.Тиші LP",
            albumSlug: "vidchuttya-tyshi-lp"
        ),
        LyricQuote(
            text: "Я повернуся туди! Я знайду слова,\nЩо зруйнують відстань, знищать прірви лід,\nІ теплом овіє, і врятує світ твоя краса,",
            songTitle: "Зима",
            albumTitle: "Відчуття.Тиші LP",
            albumSlug: "vidchuttya-tyshi-lp"
        ),
        LyricQuote(
            text: "Я бачу морок, бачу біль,\nПорожніх слів вторинність значень,\nГлевких думок жадану цвіль,\nАле тебе я там не бачу...",
            songTitle: "Noli Respicere",
            albumTitle: "Відчуття.Тиші LP",
            albumSlug: "vidchuttya-tyshi-lp"
        ),
        LyricQuote(
            text: "В тобі і в собі наяву й уві сні шукав...\nУ дивних словах, у власних думках блукав...\nДивні сади, мертві мости за собою лишав...",
            songTitle: "Востаннє",
            albumTitle: "Відчуття.Тиші LP",
            albumSlug: "vidchuttya-tyshi-lp"
        ),
        LyricQuote(
            text: "Спи в мені, моя жива безодня...\nСпи й не бійсь, ще дихаю сьогодні...\nПогляд твій слова на стелі пише,",
            songTitle: "Безодня",
            albumTitle: "Відчуття.Тиші LP",
            albumSlug: "vidchuttya-tyshi-lp"
        ),
        LyricQuote(
            text: "Ти можеш знищити всі свої щити чи піти\nТи прагнеш винайти трохи істини і війни вини",
            songTitle: "До Астарти",
            albumTitle: "Злочин",
            albumSlug: "crime"
        ),
        LyricQuote(
            text: "Привіт, мій страх,\nВ мені ти знов\nІ назавжди моє життя\nСтираєш все до самоти...",
            songTitle: "Зомбі",
            albumTitle: "Зомбі",
            albumSlug: "zombi"
        ),
        LyricQuote(
            text: "Число ненависті штовхає кров по тілу\nВоно кипить, пульсує - ти ж не так хотіла, правда?",
            songTitle: "Число ненависті",
            albumTitle: "Bonus Track",
            albumSlug: "bonus"
        ),
    ]

    static var randomQuote: LyricQuote {
        quotes.randomElement() ?? quotes[0]
    }
}

private struct LyricQuoteEntry: TimelineEntry {
    let date: Date
    let quote: LyricQuote
}

private struct LyricQuoteProvider: TimelineProvider {
    func placeholder(in context: Context) -> LyricQuoteEntry {
        LyricQuoteEntry(date: .now, quote: LyricQuoteCatalog.quotes[0])
    }

    func getSnapshot(in context: Context, completion: @escaping (LyricQuoteEntry) -> Void) {
        completion(LyricQuoteEntry(date: .now, quote: LyricQuoteCatalog.randomQuote))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<LyricQuoteEntry>) -> Void) {
        let entry = LyricQuoteEntry(date: .now, quote: LyricQuoteCatalog.randomQuote)
        let nextUpdate = Calendar.current.date(byAdding: .day, value: 1, to: .now)
            ?? .now.addingTimeInterval(86_400)
        completion(Timeline(entries: [entry], policy: .after(nextUpdate)))
    }
}

private func currentLanguage() -> String {
    let saved = UserDefaults(suiteName: "group.io.github.turskyi.Sensilence")?.string(forKey: "appLanguage")
        ?? UserDefaults.standard.string(forKey: "appLanguage")
        ?? "uk"
    return saved
}

private func localizedAlbumTitle(slug: String, fallback: String, lang: String) -> String {
    if lang == "uk" {
        return fallback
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

private func localizedSongTitle(_ title: String, lang: String) -> String {
    if lang == "uk" {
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

private struct LyricQuoteWidgetView: View {
    let entry: LyricQuoteEntry
    let lang = currentLanguage()

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(verbatim: lang == "uk" ? "ЛІРИЧНА ЦИТАТА" : "LYRIC QUOTE")
                    .font(.system(size: 10, weight: .semibold, design: .rounded))
                    .tracking(1.2)
                    .foregroundStyle(.white.opacity(0.65))

                Spacer()

                Button(intent: ShuffleLyricQuoteIntent()) {
                    Image(systemName: "shuffle")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(width: 30, height: 30)
                        .background(.white.opacity(0.12), in: Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(lang == "uk" ? "Інша цитата" : "Shuffle quote")
            }

            Spacer(minLength: 0)

            Text(verbatim: entry.quote.text)
                .font(.system(.title3, design: .serif, weight: .medium))
                .foregroundStyle(.white)
                .lineLimit(4)
                .minimumScaleFactor(0.75)
                .fixedSize(horizontal: false, vertical: true)

            Spacer(minLength: 0)

            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(verbatim: localizedSongTitle(entry.quote.songTitle, lang: lang))
                        .font(.system(.subheadline, weight: .bold))
                        .foregroundStyle(.white)
                        .lineLimit(1)

                    Text(verbatim: localizedAlbumTitle(slug: entry.quote.albumSlug, fallback: entry.quote.albumTitle, lang: lang))
                        .font(.system(.caption, weight: .regular))
                        .foregroundStyle(.white.opacity(0.62))
                        .lineLimit(1)
                }

                Spacer()

                if let appURL = entry.quote.appURL {
                    Link(destination: appURL) {
                        Image(systemName: "play.fill")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(width: 40, height: 40)
                            .background(.white.opacity(0.14), in: Circle())
                    }
                    .accessibilityLabel(lang == "uk" ? "Відтворити пісню" : "Play song")
                }
            }
        }
        .padding(16)
        .containerBackground(for: .widget) {
            LinearGradient(
                colors: [Color(red: 0.18, green: 0.17, blue: 0.19), Color(red: 0.07, green: 0.07, blue: 0.08)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
        .widgetURL(entry.quote.appURL)
    }
}

struct LyricQuoteWidget: Widget {
    static let kind = "LyricQuoteWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: Self.kind, provider: LyricQuoteProvider()) { entry in
            LyricQuoteWidgetView(entry: entry)
        }
        .configurationDisplayName(currentLanguage() == "uk" ? "Лірична цитата" : "Lyric Quote")
        .description(currentLanguage() == "uk" ? "Цитата з пісні гурту «Відчуття.Тиші»." : "Lyric quote from the band «Відчуття.Тиші».")
        .supportedFamilies([.systemMedium, .systemLarge])
    }
}

struct ShuffleLyricQuoteIntent: AppIntent {
    static let title: LocalizedStringResource = "Інша цитата"

    func perform() async throws -> some IntentResult {
        WidgetCenter.shared.reloadTimelines(ofKind: "LyricQuoteWidget")
        return .result()
    }
}

@main
struct LyricQuoteWidgetBundle: WidgetBundle {
    var body: some Widget {
        LyricQuoteWidget()
    }
}
