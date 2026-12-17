import Foundation
import AVFoundation
import MediaPlayer
import SwiftUI

#if os(iOS) || os(tvOS) || os(visionOS)
import UIKit
typealias PlatformImage = UIImage
#elseif canImport(AppKit)
import AppKit
typealias PlatformImage = NSImage
#endif

enum RepeatMode: String, CaseIterable {
    case off
    case all
    case one
}

@Observable
final class AudioPlayerService: NSObject, @unchecked Sendable {
    static let shared = AudioPlayerService()

    private var player: AVPlayer = AVPlayer()
    private var timeObserverToken: Any?

    // State
    var currentSong: SongModel?
    var isPlaying: Bool = false
    var isKaraokeMode: Bool = false
    var currentTime: Double = 0.0
    var duration: Double = 0.0
    var playlist: [SongModel] = []
    var currentIndex: Int = 0

    var shuffleEnabled: Bool = false
    var repeatMode: RepeatMode = .off

    var playbackError: String?
    var showErrorAlert: Bool = false

    override init() {
        super.init()
        setupAudioSession()
        setupRemoteCommands()
        setupInterruptionObserver()
        setupPlayerTimeObserver()
    }

    private func setupAudioSession() {
        #if os(iOS) || os(tvOS) || os(visionOS)
        let session = AVAudioSession.sharedInstance()
        do {
            try session.setCategory(.playback, mode: .default, options: [])
        } catch {
            handlePlaybackError("Unable to configure audio playback: \(error.localizedDescription)")
        }

        Task.detached(priority: .userInitiated) { [weak self] in
            do {
                try session.setActive(true, options: [])
            } catch {
                await MainActor.run {
                    self?.handlePlaybackError("Unable to activate audio session: \(error.localizedDescription)")
                }
            }
        }
        #endif
    }

    func playSong(_ song: SongModel, in playlist: [SongModel] = []) {
        self.currentSong = song
        if !playlist.isEmpty {
            self.playlist = playlist
            if let idx = playlist.firstIndex(where: { $0.id == song.id }) {
                self.currentIndex = idx
            }
        }

        let urlString = isKaraokeMode ? (song.karaokeAudioUrl ?? song.audioUrl) : song.audioUrl
        guard let audioStr = urlString, let url = URL(string: audioStr) else {
            handlePlaybackError("Invalid audio URL for '\(song.title)'.")
            return
        }

        loadAndPlayURL(url, time: .zero)
    }

    private func loadAndPlayURL(_ url: URL, time: CMTime) {
        let playerItem = AVPlayerItem(url: url)
        player.replaceCurrentItem(with: playerItem)

        if time > .zero {
            player.seek(to: time, toleranceBefore: .zero, toleranceAfter: .zero)
        }

        player.play()
        isPlaying = true
        updateNowPlayingInfo()

        NotificationCenter.default.removeObserver(self, name: AVPlayerItem.didPlayToEndTimeNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(playerItemDidReachEnd), name: AVPlayerItem.didPlayToEndTimeNotification, object: playerItem)
    }

    func pause() {
        if isPlaying {
            player.pause()
            isPlaying = false
            updateNowPlayingInfo()
        }
    }

    func togglePlayPause() {
        if isPlaying {
            player.pause()
            isPlaying = false
        } else {
            player.play()
            isPlaying = true
        }
        updateNowPlayingInfo()
    }

    func seek(to seconds: Double) {
        let targetTime = CMTime(seconds: seconds, preferredTimescale: 1000)
        player.seek(to: targetTime, toleranceBefore: .zero, toleranceAfter: .zero)
        currentTime = seconds
        updateNowPlayingInfo()
    }

    func toggleKaraoke() {
        guard let song = currentSong, song.hasKaraoke else { return }
        isKaraokeMode.toggle()

        let currentCMTime = player.currentTime()
        let targetURLString = isKaraokeMode ? song.karaokeAudioUrl : song.audioUrl

        guard let urlStr = targetURLString, let url = URL(string: urlStr) else { return }

        let wasPlaying = isPlaying
        loadAndPlayURL(url, time: currentCMTime)
        if !wasPlaying {
            player.pause()
            isPlaying = false
        }
    }

    func nextSong() {
        guard !playlist.isEmpty else { return }
        if shuffleEnabled {
            currentIndex = Int.random(in: 0..<playlist.count)
        } else {
            currentIndex = (currentIndex + 1) % playlist.count
        }
        playSong(playlist[currentIndex], in: playlist)
    }

    func previousSong() {
        guard !playlist.isEmpty else { return }
        if currentTime > 3.0 {
            seek(to: 0.0)
            return
        }
        if shuffleEnabled {
            currentIndex = Int.random(in: 0..<playlist.count)
        } else {
            currentIndex = (currentIndex - 1 + playlist.count) % playlist.count
        }
        playSong(playlist[currentIndex], in: playlist)
    }

    @objc private func playerItemDidReachEnd() {
        switch repeatMode {
        case .one:
            seek(to: 0.0)
            player.play()
        case .all:
            nextSong()
        case .off:
            if currentIndex < playlist.count - 1 {
                nextSong()
            } else {
                isPlaying = false
                seek(to: 0.0)
            }
        }
    }

    private func setupPlayerTimeObserver() {
        let interval = CMTime(seconds: 0.5, preferredTimescale: 1000)
        timeObserverToken = player.addPeriodicTimeObserver(forInterval: interval, queue: .main) { [weak self] time in
            guard let self = self else { return }
            self.currentTime = time.seconds.isFinite ? time.seconds : 0.0
            if let currentItem = self.player.currentItem {
                let d = currentItem.duration.seconds
                self.duration = d.isFinite ? d : 0.0
            }
        }
    }

    private func setupRemoteCommands() {
        let commandCenter = MPRemoteCommandCenter.shared()

        commandCenter.playCommand.addTarget { [weak self] _ in
            self?.togglePlayPause()
            return .success
        }

        commandCenter.pauseCommand.addTarget { [weak self] _ in
            self?.togglePlayPause()
            return .success
        }

        commandCenter.nextTrackCommand.addTarget { [weak self] _ in
            self?.nextSong()
            return .success
        }

        commandCenter.previousTrackCommand.addTarget { [weak self] _ in
            self?.previousSong()
            return .success
        }

        commandCenter.changePlaybackPositionCommand.addTarget { [weak self] event in
            if let posEvent = event as? MPChangePlaybackPositionCommandEvent {
                self?.seek(to: posEvent.positionTime)
                return .success
            }
            return .commandFailed
        }
    }

    private func updateNowPlayingInfo() {
        guard let song = currentSong else {
            MPNowPlayingInfoCenter.default().nowPlayingInfo = nil
            return
        }

        var nowPlayingInfo = [String: Any]()
        nowPlayingInfo[MPMediaItemPropertyTitle] = song.title
        nowPlayingInfo[MPMediaItemPropertyArtist] = song.band.displayName
        if let albumTitle = song.album?.title {
            nowPlayingInfo[MPMediaItemPropertyAlbumTitle] = albumTitle
        }

        nowPlayingInfo[MPNowPlayingInfoPropertyElapsedPlaybackTime] = currentTime
        nowPlayingInfo[MPMediaItemPropertyPlaybackDuration] = duration
        nowPlayingInfo[MPNowPlayingInfoPropertyPlaybackRate] = isPlaying ? 1.0 : 0.0

        MPNowPlayingInfoCenter.default().nowPlayingInfo = nowPlayingInfo

        if let coverUrlStr = song.resolvedCoverUrl, let url = URL(string: coverUrlStr) {
            Task.detached(priority: .background) { [weak self] in
                guard let self = self,
                      let data = try? Data(contentsOf: url),
                      let image = PlatformImage(data: data) else { return }

                let artwork = MPMediaItemArtwork(boundsSize: image.size) { _ in image }

                await MainActor.run {
                    if self.currentSong?.id == song.id {
                        var info = MPNowPlayingInfoCenter.default().nowPlayingInfo ?? [:]
                        info[MPMediaItemPropertyArtwork] = artwork
                        MPNowPlayingInfoCenter.default().nowPlayingInfo = info
                    }
                }
            }
        }
    }

    private func setupInterruptionObserver() {
        #if os(iOS) || os(tvOS) || os(visionOS)
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleInterruption),
            name: AVAudioSession.interruptionNotification,
            object: nil
        )
        #endif
    }

    @objc private func handleInterruption(notification: Notification) {
        #if os(iOS) || os(tvOS) || os(visionOS)
        guard let userInfo = notification.userInfo,
              let typeValue = userInfo[AVAudioSessionInterruptionTypeKey] as? UInt,
              let type = AVAudioSession.InterruptionType(rawValue: typeValue) else {
            return
        }

        if type == .began {
            player.pause()
            isPlaying = false
        } else if type == .ended {
            if let optionsValue = userInfo[AVAudioSessionInterruptionOptionKey] as? UInt {
                let options = AVAudioSession.InterruptionOptions(rawValue: optionsValue)
                if options.contains(.shouldResume) {
                    player.play()
                    isPlaying = true
                }
            }
        }
        #endif
    }

    func handlePlaybackError(_ message: String) {
        self.playbackError = message
        self.showErrorAlert = true
        self.isPlaying = false
    }
}
