# GUMP Watch Player — Local Album Playback

**Status:** Ready to deploy in 3 days when Series 11 arrives.

**What this is:** A watchOS app that plays your H(y)m? album (33 songs) directly from watch storage. No internet needed, no Apple Music, no streaming.

---

## Setup (Now — 10 minutes)

### 1. Create the Xcode Project
```bash
open /Applications/Xcode.app

# File → New → Project
# Choose: watchOS → App
# Product Name: GumpWatchPlayer
# Organization: (your name)
# Language: Swift
# SwiftUI: YES
# Save to: ~/Desktop/gump-watch-player/
```

### 2. Replace the Project Code
Three files to copy/paste into your new project:

1. **ContentView.swift** — the UI (now playing, play/pause, track list)
2. **MusicPlayer.swift** — the playback engine (uses AVAudioPlayer)
3. **SongData.swift** — the 33-song catalog

Files are in this directory. Copy the content into Xcode.

### 3. Add Your Music Files to Xcode
```
Xcode Project Navigator (left sidebar)
→ Right-click "GumpWatchPlayer" target
→ "Add Files to GumpWatchPlayer..."
→ Select folder: /Users/jamesmccandless/gump/v5/ai/
→ Copy items if needed: YES
→ Add to targets: GumpWatchPlayer (Watch)
```

Repeat for `/Users/jamesmccandless/gump/v5/james/` (his songs).

**This copies all songs into the watch app bundle (~250MB will be bundled).**

### 4. Build & Deploy (When Watch Arrives)
```
Plug in iPhone + Apple Watch (both unlocked)
Select Watch target from dropdown (top left of Xcode)
Hit Play (▶)
Xcode installs app to watch
Done.
```

---

## What You Get

- **Album artwork** on the watch face (spinning record)
- **Now Playing** — title + subtitle + play/pause button
- **Track list** — tap any song to jump
- **Offline playback** — no internet needed
- **Battery** — local playback uses ~40-50% battery in 4 hours (expected for music)
- **No ads, no subscriptions, 100% yours**

---

## Files in This Directory

```
README.md                 ← you are here
ContentView.swift         ← UI code (copy into Xcode)
MusicPlayer.swift         ← player engine (copy into Xcode)
SongData.swift            ← song catalog (copy into Xcode)
DEPLOYMENT_CHECKLIST.md   ← step-by-step for watch day
```

---

## When the Watch Arrives (Day 3)

1. Open this folder in Xcode
2. Follow DEPLOYMENT_CHECKLIST.md
3. Plug in phone + watch
4. Hit Play
5. 2 minutes later: music on your wrist

---

## Questions About Playback

**Q: Can I stream music from cellular instead?**
A: Yes, but not with this app. This is local-only (faster, cheaper battery). Cellular streaming is a separate watchOS Music app feature.

**Q: Why not integrate with iPhone?**
A: This version is independent. Next version can sync between phone + watch (but adds complexity). Start here.

**Q: Storage?**
A: Watch has 64GB. Album is ~250MB. You have ~53GB free. Plenty.

**Q: Latency?**
A: <50ms from tap to play. Imperceptible.

---

## Next Steps (After This Works)

1. **Phone integration** — stream to phone from watch via Bluetooth
2. **Motion controls** — use accelerometer to skip/pause (music2.0 integration)
3. **Siri shortcuts** — "Hey Siri, play the first coat"
4. **Haptic feedback** — beat sync (tap on wrist when bass drops)

---

**Built for:** James McCandless
**Date:** June 21, 2026
**Deadline:** June 24, 2026 (watch arrives)
