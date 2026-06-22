# Xcode Project Setup — Manual Steps

If you prefer to set up the project yourself (instead of using templates):

---

## Option A: Use Xcode Template (Recommended)

```bash
open /Applications/Xcode.app

# File → New → Project
# Template: watchOS → App
# Product Name: GumpWatchPlayer
# Organization: (your name)
# Interface: SwiftUI
# Language: Swift
# Save to: ~/Desktop/gump-watch-player/
```

Then:
1. Delete the default `ContentView.swift`
2. Copy/paste the three files from this folder:
   - `ContentView.swift` (replace)
   - `MusicPlayer.swift` (new)
   - `SongData.swift` (new)

---

## Option B: Manual Xcode Setup

```bash
# Create project folder
mkdir -p ~/Desktop/gump-watch-player/GumpWatchPlayer

# Create Xcode project from scratch
open /Applications/Xcode.app

# File → New → Project
# Choose watchOS → App
# Fill in details
# Save to ~/Desktop/gump-watch-player/
```

---

## File Structure After Setup

```
~/Desktop/gump-watch-player/
├── GumpWatchPlayer.xcodeproj/        ← Xcode project (Xcode creates this)
│   └── project.pbxproj               ← Project configuration
├── GumpWatchPlayer/                   ← App source (Xcode creates this)
│   ├── ContentView.swift              ← UI (REPLACE with our file)
│   ├── GumpWatchPlayerApp.swift       ← Entry point (Xcode creates)
│   ├── MusicPlayer.swift              ← ADD our file
│   └── SongData.swift                 ← ADD our file
├── GumpWatchPlayer Watch/             ← Watch target (Xcode creates)
│   └── (same structure)
├── README.md                          ← This guide
├── DEPLOYMENT_CHECKLIST.md            ← Day 3 guide
└── XCODE_SETUP.md                     ← You are here

After adding songs:
├── GumpWatchPlayer/
│   ├── Songs/                         ← NEW folder with all .mp3 files
│   │   ├── first_coat.mp3
│   │   ├── coupled_dynamics_remix.mp3
│   │   └── ... (31 more)
└── ...
```

---

## Importing the Code Files

### In Xcode:

```
1. Left sidebar: Project Navigator
2. Under "GumpWatchPlayer" target:
   - File → Delete (old ContentView.swift)
   - File → Add Files to GumpWatchProject...
   - Select ContentView.swift, MusicPlayer.swift, SongData.swift
   - Checkboxes: ☑ Copy items, ☑ Add to targets
```

---

## Adding Music Files

### Get the files ready:

```bash
# All AI-generated tracks
ls /Users/jamesmccandless/gump/v5/ai/ | grep .mp3

# All James's tracks
ls /Users/jamesmccandless/gump/v5/james/ | grep .mp3
```

### In Xcode:

```
1. Right-click "GumpWatchPlayer" in navigator
2. "Add Files to GumpWatchProject..."
3. Navigate to /Users/jamesmccandless/gump/v5/ai/
4. Click "Options..." button
5. Set "Copy items if needed": ☑
6. Add to targets: ☑ GumpWatchPlayer (Watch)
7. Click "Add"
8. Repeat for /Users/jamesmccandless/gump/v5/james/
```

---

## Build Settings (Usually Auto)

Xcode sets these automatically for watchOS:

```
Minimum Deployment Target: watchOS 10.0+
Target Architecture: ARM64
Audio Framework: AVFoundation
```

**No manual config needed unless you get strange errors.**

---

## Common Xcode Behaviors

### Blue highlight with dot = file needs to be saved
```
Just build/run (Cmd+R) — Xcode saves automatically.
```

### "Clean Build Folder" if things get weird
```
⌘Shift+K

This deletes intermediate build files. Slow rebuild, but fixes strange state.
```

### Watch shows "installing app" but hangs
```
Wait 2-3 minutes. Large file transfers can take time.
If stuck >5 min: force quit Xcode (⌘Q), unplug watch, restart.
```

---

## Verify Everything Before "Play"

Before you hit ▶ (build/deploy):

```
Checklist:
  ☑ Target selection: "GumpWatchPlayer (Watch)"
  ☑ Device selection: "Apple Watch Series 11"
  ☑ No red X marks in Project Navigator (means compile error)
  ☑ All .mp3 files visible under "Copy Bundle Resources" phase
```

Check "Copy Bundle Resources":
```
1. Select "GumpWatchPlayer" in navigator
2. Tab: "Build Phases"
3. Expand "Copy Bundle Resources"
4. You should see all .mp3 files listed
```

---

## If Build Fails

### Error: "File not found: [filename].mp3"
```
Solution: Repeat "Add Files..." step, make sure files are added to WATCH target specifically.
```

### Error: "Cannot find 'Song' in scope"
```
Solution: SongData.swift wasn't added, or is added to wrong target.
Check navigator → ensure SongData.swift is in GumpWatchPlayer folder AND GumpWatchPlayer (Watch) target is checked.
```

### Error: "AVAudioPlayer not available"
```
This is a false positive in Xcode's linter. Ignore it.
The actual build will work (watchOS supports AVAudioPlayer).
```

### Error: Multiple "Cannot find in scope" errors
```
All three files (ContentView, MusicPlayer, SongData) weren't added together.
Delete all three from Project Navigator.
Re-add them together, checking "Add to targets: GumpWatchPlayer (Watch)".
```

---

## After Successful Build

Xcode will:
1. Compile (30 sec)
2. Package with songs (30-60 sec depending on network)
3. Install to watch (30-120 sec)
4. Launch app

You'll see progress in Xcode's output pane (bottom).

App is ready when it appears on watch screen.

---

## Next: Run DEPLOYMENT_CHECKLIST.md

Once the project opens and builds, follow `DEPLOYMENT_CHECKLIST.md` for the actual deployment steps.

---

**Timeline:** Now (prep) → June 24 (deploy)
**Setup time:** 10-15 minutes
**Troubleshooting:** Usually <5 minutes
