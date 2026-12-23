# ArenaAI for iOS — build & install guide (NO Mac needed)

An unofficial, independent wrapper app that shows **arena.ai** on your iPhone as a real
app: native tabs, saved logins, share button, dark mode. Not affiliated with or endorsed
by Arena / LMArena. The app saves no passwords, creates no accounts, and bypasses no rules.

> **Why is this a project and not a ready-made .ipa file?** Apple locks iOS behind two
> walls: (1) apps can only be *compiled* with Apple's SDK on a Mac, and (2) the iPhone
> *refuses to install* anything not signed by an Apple-issued certificate. This project
> solves wall (1) with **GitHub's free cloud Macs** and wall (2) with **Sideloadly** on
> your Windows PC (free).

## What you need

- Windows PC + USB cable
- Your iPhone (iOS 16 or later)
- A free **GitHub** account (github.com)
- A free **Apple ID** (the one you use on your iPhone)
- ~20 minutes the first time, ~2 minutes each week after

---

## STEP 1 — Upload the project to GitHub (5 min)

1. Go to **github.com** → sign in (create a free account if needed).
2. Click **+** (top right) → **New repository**.
3. Name it `arenaai-ios`, choose **Public**, click **Create repository**.
4. Click **uploading an existing file**.
5. Unzip `ArenaAI-iOS.zip` on your PC and drag **the contents of the folder**
   (ArenaAI.xcodeproj, ArenaAI, .github, README.md) into the page.
   - Important: `.github` must end up at the top level of the repo (that is the build robot).
6. Click **Commit changes**.

## STEP 2 — Build the app on Apple's cloud Mac (3 min + waiting)

1. In your new repo, open the **Actions** tab → click **I understand my workflows, go
   ahead and enable them** if asked.
2. Click **Build iOS App** (left side) → **Run workflow** → **Run workflow** (green).
3. Wait ~5–10 minutes. When it finishes (green check), open the run → scroll to
   **Artifacts** → download **ArenaAI-iOS** (contains `ArenaAI.ipa`).
4. Unzip it — you now have `ArenaAI.ipa`. (GitHub keeps artifacts 90 days — re-download
   any time.)

## STEP 3 — Sign & install to your iPhone with Sideloadly (5 min)

1. On your Windows PC install **Sideloadly** (sideloadly.io). If it asks, also install
   **iTunes for Windows** (Apple drivers so the iPhone is detected).
2. Plug your iPhone into the PC. Unlock it and tap **Trust** if asked.
3. Open Sideloadly → drag `ArenaAI.ipa` into it.
4. Enter your **Apple ID** (your normal one) and click **Start**.
5. If iOS says "Untrusted Developer": on the iPhone go to
   **Settings → General → VPN & Device Management →** tap your Apple ID → **Trust**.
6. The **ArenaAI** icon appears on your home screen. Done!

## STEP 4 — The 7-day refresh (2 minutes, weekly)

A free Apple ID signature lasts **7 days**. When the app stops opening:

- Plug the iPhone into the PC → open Sideloadly → drag `ArenaAI.ipa` → Start again.
- Your logins and tabs **stay** — you are just re-signing, not reinstalling.
- (Alternative: **AltStore** on Windows can auto-refresh over Wi-Fi — altstore.io.)

---

## Shortcut: if you ever have a Mac (borrowed is fine)

1. Unzip → open `ArenaAI.xcodeproj` in Xcode (free from the Mac App Store).
2. Select the **ArenaAI** target → **Signing & Capabilities** → pick your Apple ID team.
3. Plug in the iPhone → select it as the run destination → press **Cmd+R**.
4. Same 7-day rule with a free account; a paid Apple Developer account ($99/year) makes
   it last a year and adds TestFlight wireless installs.

## v1 features

- Native tab bar (add / switch / close tabs), logins kept per tab
- Back / forward / reload, share, open-in-Safari
- Camera / mic / photo permissions ready (upload and dictation on the site work)
- Dark mode follows the system
- Honest About screen with the unofficial disclosure

## Privacy & rules

- No password capture, no account automation, no quota or policy bypass.
- Your sign-in session is stored by the arena.ai website itself in this app's standard
  web storage on your iPhone.
- Unofficial independent project — same disclosure as the Windows app.
