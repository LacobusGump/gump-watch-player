import SwiftUI

struct ContentView: View {
    @StateObject private var player = MusicPlayer()
    @State private var showingTrackList = false

    var body: some View {
        ZStack {
            // Background
            Color.black.ignoresSafeArea()

            VStack(spacing: 12) {
                // Title
                Text("H(y)m?")
                    .font(.system(size: 16, weight: .semibold, design: .default))
                    .foregroundColor(Color(hue: 0.08, saturation: 0.45, brightness: 0.78))
                    .padding(.top, 4)

                Spacer()

                // Spinning Vinyl Record
                Image(systemName: "record.circle.fill")
                    .font(.system(size: 48))
                    .foregroundColor(Color(hue: 0.08, saturation: 0.45, brightness: 0.78))
                    .rotationEffect(.degrees(player.isPlaying ? 360 : 0))
                    .animation(.linear(duration: 4).repeatForever(autoreverses: false), value: player.isPlaying)
                    .padding(.vertical, 8)

                Spacer()

                // Now Playing
                if let song = player.currentSong {
                    VStack(spacing: 4) {
                        Text(song.title)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.white)
                            .lineLimit(2)
                            .multilineTextAlignment(.center)

                        Text(song.subtitle)
                            .font(.system(size: 10, weight: .regular))
                            .foregroundColor(Color(white: 0.6))
                            .lineLimit(1)
                            .multilineTextAlignment(.center)

                        Text("Track \(song.trackNumber)/33")
                            .font(.system(size: 9, weight: .light))
                            .foregroundColor(Color(white: 0.5))
                    }
                    .padding(.horizontal, 8)
                }

                // Progress Bar
                if player.duration > 0 {
                    VStack(spacing: 2) {
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 2)
                                    .fill(Color.gray.opacity(0.3))

                                RoundedRectangle(cornerRadius: 2)
                                    .fill(Color(hue: 0.08, saturation: 0.45, brightness: 0.78))
                                    .frame(width: geo.size.width * (player.currentTime / player.duration))
                            }
                            .frame(height: 3)
                            .onTapGesture { location in
                                let percent = location.x / geo.size.width
                                player.seek(to: percent * player.duration)
                            }
                        }
                        .frame(height: 3)

                        HStack {
                            Text(formatTime(player.currentTime))
                                .font(.system(size: 8, weight: .light, design: .monospaced))
                                .foregroundColor(Color(white: 0.5))
                            Spacer()
                            Text(formatTime(player.duration))
                                .font(.system(size: 8, weight: .light, design: .monospaced))
                                .foregroundColor(Color(white: 0.5))
                        }
                    }
                }

                // Play/Pause Button
                Button(action: player.togglePlayPause) {
                    Image(systemName: player.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                        .font(.system(size: 36))
                        .foregroundColor(Color(hue: 0.08, saturation: 0.45, brightness: 0.78))
                }
                .buttonStyle(PlainButtonStyle())

                // Skip / Previous
                HStack(spacing: 16) {
                    Button(action: player.previous) {
                        Image(systemName: "backward.fill")
                            .font(.system(size: 14))
                            .foregroundColor(Color(white: 0.6))
                    }
                    .buttonStyle(PlainButtonStyle())

                    Button(action: player.skip) {
                        Image(systemName: "forward.fill")
                            .font(.system(size: 14))
                            .foregroundColor(Color(white: 0.6))
                    }
                    .buttonStyle(PlainButtonStyle())
                }

                // Track List Button
                Button(action: { showingTrackList.toggle() }) {
                    Text("Tracks")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(Color(hue: 0.08, saturation: 0.45, brightness: 0.78))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(4)
                }
                .buttonStyle(PlainButtonStyle())

                Spacer()
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
        }
        .sheet(isPresented: $showingTrackList) {
            TrackListView(player: player, isPresented: $showingTrackList)
        }
        .onAppear {
            player.play()
        }
    }

    private func formatTime(_ seconds: TimeInterval) -> String {
        let mins = Int(seconds) / 60
        let secs = Int(seconds) % 60
        return String(format: "%d:%02d", mins, secs)
    }
}

struct TrackListView: View {
    @ObservedObject var player: MusicPlayer
    @Binding var isPresented: Bool

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    Text("Tracks")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(hue: 0.08, saturation: 0.45, brightness: 0.78))
                    Spacer()
                    Button(action: { isPresented = false }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(Color(white: 0.6))
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color.gray.opacity(0.1))

                ScrollView {
                    VStack(spacing: 6) {
                        ForEach(0..<ALBUM_SONGS.count, id: \.self) { index in
                            let song = ALBUM_SONGS[index]
                            Button(action: {
                                player.selectTrack(index)
                                isPresented = false
                            }) {
                                HStack(spacing: 8) {
                                    Text("\(index + 1)")
                                        .font(.system(size: 10, weight: .light, design: .monospaced))
                                        .foregroundColor(Color(white: 0.5))
                                        .frame(width: 16)

                                    VStack(alignment: .leading, spacing: 1) {
                                        Text(song.title)
                                            .font(.system(size: 11, weight: .semibold))
                                            .foregroundColor(player.currentTrackIndex == index ? Color(hue: 0.08, saturation: 0.45, brightness: 0.78) : .white)
                                            .lineLimit(1)

                                        Text(song.subtitle)
                                            .font(.system(size: 8, weight: .light))
                                            .foregroundColor(Color(white: 0.5))
                                            .lineLimit(1)
                                    }

                                    Spacer()

                                    if player.currentTrackIndex == index {
                                        Image(systemName: "play.fill")
                                            .font(.system(size: 8))
                                            .foregroundColor(Color(hue: 0.08, saturation: 0.45, brightness: 0.78))
                                    }
                                }
                                .padding(.horizontal, 8)
                                .padding(.vertical, 6)
                                .contentShape(Rectangle())
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.vertical, 6)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
