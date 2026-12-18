# Guidelines & Rules for AI Agents

Every AI Agent working on this repository MUST strictly follow these rules.

---

## HARD RULES — VIOLATION IS UNACCEPTABLE
1. **Display Name vs Technical Slug**:
   - Display Name: ONLY Відчуття.Тиші. NEVER use "Sensilence" as a display name on home screen or App Store.
   - Technical Slug: "Sensilence" is reserved exclusively for folders, repository name, Xcode project name, bundle identifier (`io.github.turskyi.Sensilence`), and path slugs.
2. **Git & File Operations**:
   - Do NOT commit, push, delete files, or rename/move files without explicit confirmation from the user. Work in place and report diffs clearly.
3. **Data Authenticity**:
   - Do NOT invent song titles, lyrics, audio URLs, covers, album names, band history, or links.
   - Copy ONLY from website DB (`/Users/dmytro/development/web/nextjs/sensilence`).
4. **No Third-Party Monetization or Auth**:
   - Absolutely NO user login, subscription, payments, Clerk, Stripe, OpenAI, user accounts, or Firebase Analytics on iOS. The app is 100% public and read-only.
5. **SwiftUI & State Management**:
   - Modern SwiftUI ONLY. No UIKit screen controllers (wrapping `AVPlayer` / system controls is allowed).
   - Storage: Use `SwiftData` for cached models (Albums, Songs) + on-demand cached audio files.
   - `UserDefaults` / `@AppStorage` ONLY for simple preferences (font size, language preference, last played state). NEVER store data collections in `UserDefaults`.
6. **Fan-App Positioning**:
   - Positioning MUST explicitly state that this is a fan app designed for getting familiar with the band.
   - Must include links to Apple Music and YouTube with clear notes that sound quality is better there and listening there supports the band financially.
7. **Karaoke Model & Timestamp Switch**:
   - Main audio URL (`audioUrl`) and instrumental audio URL (`karaokeAudioUrl`).
   - Toggling karaoke MUST capture `player.currentTime()`, switch the `AVPlayerItem` URL, seek instantly with zero tolerance (`toleranceBefore: .zero, toleranceAfter: .zero`), and resume playback.
   - Hide the karaoke button whenever `karaokeAudioUrl` is `null` / `nil`.
8. **Data Verification & Counting**:
   - After loading data, verify album and song counts against the Android project and backend database.
   - Current reference counts:
     - Albums: 5 (Відчуття.Тиші LP, Злочин, Зомбі, Bonus Track, Zigmund Afraid)
     - Songs total: 29 (13 + 5 + 4 + 4 + 3)
   - If counts mismatch or audio/cover/lyrics are missing where Android has them, STOP and report immediately.
9. **Repo Hygiene & Secrets**:
   - Respect `.gitignore`. Never commit `build/`, `DerivedData/`, `xcuserdata/`, `.env`, certificates, or private keys.
10. **Error Pattern**:
    - All runtime audio/network errors must present a consistent error state: Problem message + Support link (`https://turskyi.com/#/support`) + "Report to Developer" button.
    - "Report to Developer" launches `mailto:support@vidchuttiatyshi.com` with prefilled system details (App version, iOS version, device model, song title, error log).
11. **Missing Features & Capabilities**:
    - If a feature, entitlement, capability, or resource required for implementation does not exist in the project, you MUST first create it or explicitly ask the user to create/provision it. Never assume non-existent capabilities exist.

## Lyrics & Content Source of Truth

- [https://github.com/Turskyi/sensilence/blob/main/data/songs.json](https://github.com/Turskyi/sensilence/blob/main/data/songs.json) is the source of truth for all lyrics and song metadata. Do not sync lyrics or song data from the Android version anymore.
- All fallback data must be in sync with `/Users/dmytro/development/web/nextjs/sensilence/data/songs.json`.

### File Maintenance & Guidelines Limit

- The `AGENTS.md` file must never exceed 200 lines, and this rule must always be
  placed at the very end of the file (and must not be placed below line 200). If
  a new rule needs to be added, concise existing content or remove less critical
  rules to remain strictly under the 200 line limit.
