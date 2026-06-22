# Deployment Checklist — When Watch Arrives (June 24)

**Goal:** App + Album → Watch in 2 minutes.

---

## Before Plugging In (Prerequisites)

- [ ] Xcode 15+ installed (check: `xcode-select -p` in Terminal)
- [ ] iPhone + Apple Watch Series 11 are both unlocked
- [ ] Both on same WiFi network
- [ ] Watch is paired to iPhone

---

## Step 1: Open Project in Xcode

```bash
cd ~/Desktop/gump-watch-player
open GumpWatchPlayer.xcodeproj
```

Or just double-click `GumpWatchPlayer.xcodeproj` in Finder.

---

## Step 2: Add Music Files

**In Xcode, left sidebar (Project Navigator):**

```
1. Right-click on "GumpWatchPlayer" (the folder)
2. "Add Files to GumpWatchPlayer..."
3. Navigate to: /Users/jamesmccandless/gump/v5/ai/
4. Select ALL .mp3 files (or just use ⌘A)
5. Checkboxes:
   ☑ Copy items if needed
   ☑ Add to targets: GumpWatchPlayer (Watch)
6. Click "Add"
```

**Repeat for James's songs:**
```
7. Right-click again, "Add Files..."
8. Navigate to: /Users/jamesmccandless/gump/v5/james/
9. Select ALL .mp3 files
10. Same checkboxes
11. Click "Add"
```

**Wait ~30 seconds for Xcode to index.** (You'll see a progress indicator top-right.)

---

## Step 3: Select Watch Target

**Top left of Xcode window:**
```
You see: "GumpWatchPlayer > <device dropdown>"

Click the dropdown
Select: "Apple Watch Series 11 (46mm)" or "Apple Watch (device name)"
```

If you don't see it, plug in the watch + iPhone and wait 10 seconds.

---

## Step 4: Build & Deploy

```
Hit ▶ (Play button) top-left, or press Cmd+R
```

**Xcode will:**
1. Compile
2. Bundle the app + all 33 songs
3. Install to your watch
4. Launch the app

**This takes 30-120 seconds depending on song count.**

---

## Step 5: Test

On the watch:
1. App launches automatically
2. Tap **play button** (circle in center)
3. Music starts
4. Tap **Tracks** to see album
5. Tap any track to jump

---

## If Playback Fails

### No sound, but UI responds
```
• Watch may have volume off (top-left on watch face, swipe left)
• Or Bluetooth still pairing — wait 30 seconds and restart app
```

### Can't find music files
```
• Files weren't added to watch target
• Go back to Step 2, check checkboxes again
• Make sure both /v5/ai/ AND /v5/james/ were added
```

### App crashes on launch
```
• Xcode error message: read carefully (usually file path issue)
• If stuck: delete app from watch (long-press on watch), rebuild
```

### Xcode says "device not found"
```
• Unplug, wait 10 seconds
• Unlock both iPhone and Watch
• Plug back in
• Try again
```

---

## Deployment Success Criteria

- [ ] App opens on watch
- [ ] UI shows "First Coat" (track 1)
- [ ] Tapping play starts music
- [ ] Volume comes out speaker (or headphones if plugged in)
- [ ] Tap "Tracks" shows all 33 songs
- [ ] Tapping a song jumps to it

**If all ✅: You're live. Go make music.**

---

## After Deployment (Optimization)

### Battery too low during a session?
```
watchOS Power Mode: swipe up on watch face, tap Low Power Mode
This cuts audio quality slightly but extends playback.
```

### Want to add a new song later?
```
1. Copy the .mp3 to /Users/jamesmccandless/gump/v5/ai/
2. In Xcode, right-click project → Add Files → select the new file
3. Rebuild (Cmd+R)
4. Takes ~2 min to push to watch
```

### Want to test without the watch?
```
1. In Xcode, select "Apple Watch Simulator" instead of device
2. Hit ▶ (plays in simulator, audio goes to Mac)
3. Good for debugging, but music quality is different
```

---

## Questions?

If something doesn't work:
1. Read the error in Xcode (red text, usually clear)
2. Check /Users/jamesmccandless/gump/v5/ directories exist and have .mp3 files
3. Restart Xcode (⌘Q, then reopen)
4. Restart watch (hold top + bottom button until Apple logo, release)

**Last resort: Delete app from watch, rebuild from scratch (takes 2 min).**

---

**Timeline:** June 24, 2026 — watch arrives
**Estimated setup time:** 5-10 minutes including music upload
**Estimated playback time:** 4-5 hours on full battery
**Cost:** $0 (your music, your device, no subscriptions)

**Let it play.**
