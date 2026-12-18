# «Відчуття.Тиші» / Sense.Of.Silence — iOS App

Fan app for the rock band «Відчуття.Тиші» / Sense.Of.Silence from Zaporizhzhia, Ukraine.

> **Positioning Notice**: This is a fan application for getting familiar with the music band and its side project, Zigmund Afraid. For the highest sound quality and to directly support the band, please listen on [Apple Music](https://music.apple.com) and [YouTube](https://www.youtube.com/@sensilence). Official website: [sensilence.turskyi.com](https://sensilence.turskyi.com).

Join the iOS beta on TestFlight: [https://testflight.apple.com/join/ATGE568k](https://testflight.apple.com/join/ATGE568k)

---

## Features
- **Albums & Songs**: Browse all albums by «Відчуття.Тиші» and single songs by Zigmund Afraid.
- **Full-Screen Lyrics**: Sing along with full-screen formatted Ukrainian and English lyrics.
- **Home Screen Lyric Quote Widget**: Read a rotating lyric excerpt, tap to open and play its song, or shuffle to another quote.
- **Karaoke Switch**: Toggle seamlessly between original track and instrumental track from the exact same timestamp without rewinding.
- **Background & Lock Screen Control**: Integrated with `AVPlayer`, `MPNowPlayingInfoCenter`, and Remote Command Center for background audio playback and control.
- **Offline Fallback & SwiftData Caching**: Caches metadata in `SwiftData` and on-demand audio for offline listening, with bundled offline fallback data matching the Android release.
- **Localization**: Native Ukrainian (default) and English strings.

---

## Tech Stack
- **UI Framework**: SwiftUI (Declarative UI)
- **Data Persistence & Cache**: SwiftData
- **Audio Engine**: `AVPlayer` + `AVAudioSession` + `MPNowPlayingInfoCenter`
- **Architecture**: MVVM with Swift Concurrency (`async/await`, `@Observable`)
- **Backend API**: Next.js 16 REST endpoints at `https://sensilence.turskyi.com` (local path: `/Users/dmytro/development/web/nextjs/sensilence`)

---

## Project Structure
```
Sensilence/
├── App/
│   ├── SensilenceApp.swift        # App Entry Point & SwiftData ModelContainer setup
│   └── Assets.xcassets            # App Icon, Colors, Assets
├── Models/
│   ├── Schema.swift               # SwiftData & Decodable models (Album, Song, Band)
│   └── FallbackData.swift         # Bundled offline fallback dataset (synced with Android)
├── Services/
│   ├── AudioPlayerService.swift   # AVPlayer, Lock Screen controls, Karaoke timestamp swapping
│   ├── APIClient.swift            # Backend REST API client with retry & SwiftData cache sync
│   └── PreferenceStore.swift      # UserDefaults storage for font size & language preferences
├── ViewModels/
│   ├── AlbumsViewModel.swift      # Sensilence tab view state
│   ├── ZigmundAfraidViewModel.swift # Zigmund Afraid tab view state
│   └── NowPlayingViewModel.swift  # Now Playing mini player & full screen state
├── Views/
│   ├── MainTabView.swift          # Main Tab Bar («Відчуття.Тиші» & Zigmund Afraid)
│   ├── Albums/                    # Albums list & Album detail views
│   ├── ZigmundAfraid/             # Zigmund Afraid songs list view
│   ├── Player/                    # Mini player, full screen player & Karaoke controls
│   ├── Lyrics/                    # Full screen lyrics view with font controls & auto-scroll
│   ├── About/                     # About band info, support & Apple Music / YouTube links
│   └── Common/                    # Reusable components, dark theme styles & error alerts
```

---

## How to Run & Build
1. Open `Sensilence.xcodeproj` in Xcode 16+.
2. Ensure Automatic Signing is active with Bundle Identifier `io.github.turskyi.Sensilence`.
3. Select an iOS Simulator or connected iOS device (iOS 17.0+ recommended).
4. Press `Cmd + R` to build and run.

### Archiving & TestFlight Distribution
1. In Xcode, select target `Any iOS Device (arm64)`.
2. Choose **Product > Archive**.
3. Once the archive completes, click **Distribute App** to upload to App Store Connect / TestFlight.

---

## Backend API Endpoints
The web server (`/Users/dmytro/development/web/nextjs/sensilence`) exposes the following endpoints:
- `GET /api/bands` — List music projects (`SENSE_OF_SILENCE` and `ZIGMUND_AFRAID`).
- `GET /api/albums` — List all albums with cover URLs and song counts.
- `GET /api/albums/[id]` — Retrieve album detail with nested track list.
- `GET /api/songs` — Searchable catalogue of all songs across bands.
- `GET /api/songs/[id]` — Single song details with lyrics and karaoke URLs.

### Running Backend Locally
```bash
cd /Users/dmytro/development/web/nextjs/sensilence
npm run dev
```

---

## Fallback Data
Offline fallback data is bundled directly inside `FallbackData.swift`. If the backend server is unreachable, the app automatically populates `SwiftData` from this offline copy, guaranteeing full functionality without internet access.

---

## Support & Contact
- **Support Page**: [https://turskyi.com/#/support](https://turskyi.com/#/support)
- **Support Email**: [support@vidchuttiatyshi.com](mailto:support@vidchuttiatyshi.com)
