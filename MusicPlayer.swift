import AVFoundation
import SwiftUI

class MusicPlayer: NSObject, ObservableObject {
    @Published var isPlaying = false
    @Published var currentTrackIndex = 0
    @Published var currentTime: TimeInterval = 0
    @Published var duration: TimeInterval = 0
    @Published var currentSong: Song?

    private var audioPlayer: AVAudioPlayer?
    private var timer: Timer?
    private var songs = ALBUM_SONGS

    override init() {
        super.init()
        setupAudioSession()
        updateCurrentSong()
    }

    private func setupAudioSession() {
        do {
            let audioSession = AVAudioSession.sharedInstance()
            try audioSession.setCategory(.playback, mode: .default, options: [.duckOthers])
            try audioSession.setActive(true, options: .notifyOthersOnDeactivation)
        } catch {
            print("Audio session setup failed: \(error)")
        }
    }

    func play() {
        guard currentTrackIndex < songs.count else { return }

        let song = songs[currentTrackIndex]
        guard let url = Bundle.main.url(forResource: song.filename.replacingOccurrences(of: ".mp3", with: ""), withExtension: "mp3") else {
            print("Could not find file: \(song.filename)")
            return
        }

        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.delegate = self
            audioPlayer?.play()
            isPlaying = true
            duration = audioPlayer?.duration ?? 0
            startTimer()
        } catch {
            print("Playback error: \(error)")
        }
    }

    func pause() {
        audioPlayer?.pause()
        isPlaying = false
        timer?.invalidate()
    }

    func togglePlayPause() {
        if isPlaying {
            pause()
        } else {
            play()
        }
    }

    func skip() {
        currentTrackIndex = (currentTrackIndex + 1) % songs.count
        updateCurrentSong()
        play()
    }

    func previous() {
        currentTrackIndex = currentTrackIndex > 0 ? currentTrackIndex - 1 : songs.count - 1
        updateCurrentSong()
        play()
    }

    func selectTrack(_ index: Int) {
        guard index >= 0 && index < songs.count else { return }
        currentTrackIndex = index
        updateCurrentSong()
        play()
    }

    func seek(to time: TimeInterval) {
        audioPlayer?.currentTime = time
        currentTime = time
    }

    private func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            self?.currentTime = self?.audioPlayer?.currentTime ?? 0
        }
    }

    private func updateCurrentSong() {
        currentSong = songs[safe: currentTrackIndex]
    }
}

extension MusicPlayer: AVAudioPlayerDelegate {
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        skip()
    }
}

extension Array {
    subscript(safe index: Int) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}
