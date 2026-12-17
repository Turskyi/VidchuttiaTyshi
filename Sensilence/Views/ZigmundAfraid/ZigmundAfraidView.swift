import SwiftUI
import SwiftData

struct ZigmundAfraidView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(filter: #Predicate<SongModel> { $0.bandRaw == "ZIGMUND_AFRAID" }, sort: \.trackNumber)
    private var songs: [SongModel]

    @State private var showingAboutSheet = false
    @State private var langManager = LanguageManager.shared

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Header Action Row (Language Toggle & About Button)
                    HStack(spacing: 12) {
                        Button {
                            langManager.currentLanguage = langManager.currentLanguage == .uk ? .en : .uk
                        } label: {
                            Text(verbatim: langManager.currentLanguage == .uk ? "UA" : "EN")
                                .font(.subheadline.weight(.bold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(Color.brandRed)
                                .cornerRadius(8)
                        }
                        .buttonStyle(.plain)

                        Spacer()

                        Button {
                            showingAboutSheet = true
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: "info.circle.fill")
                                Text(verbatim: langManager.aboutBandTitle)
                            }
                            .font(.subheadline.weight(.semibold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(Color.white.opacity(0.12))
                            .cornerRadius(8)
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 12)

                    // Header Banner
                    HStack(spacing: 16) {
                        Image(systemName: "music.note.house.fill")
                            .font(.system(size: 36))
                            .foregroundColor(.brandRed)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(verbatim: "Zigmund Afraid")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)

                            Text(verbatim: langManager.zaSubtitle)
                                .font(.caption)
                                .foregroundColor(.lightGreyText)
                        }
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.darkCardBackground)
                    .cornerRadius(12)
                    .padding(.horizontal, 16)

                    // Direct Songs List (WITHOUT album grouping)
                    LazyVStack(spacing: 8) {
                        ForEach(songs) { song in
                            SongRowView(song: song, playlist: songs)
                        }

                        // Empty spacer item at the bottom so the last song scrolls completely above the cradled FAB
                        Color.clear
                            .frame(height: 120)
                    }
                    .padding(.horizontal, 16)
                }
                .frame(maxWidth: 720)
                .frame(maxWidth: .infinity)
                .padding(.bottom, 60)
            }
            .background(Color.black.ignoresSafeArea())
            .navigationTitle("Zigmund Afraid")
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(verbatim: "Zigmund Afraid")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
            }
            .sheet(isPresented: $showingAboutSheet) {
                AboutView()
            }
            .refreshable {
                await APIClient.shared.syncCatalog(modelContext: modelContext)
            }
        }
    }
}
