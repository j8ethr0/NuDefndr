# Changelog

All notable changes to NuDefndr releases and this transparency repository.

---

## 2026-12-01 – Version 2.7.1

Flagged photos on one screen, and a Home that puts the next thing to do first.

**Review**

- **Flagged photos open on one screen.** Tap photos to choose them, then delete, vault, redact or mark them safe.
- **Tap a scan result to open the photos it flagged.**

**Home**

- **REVIEW takes the lit band while photos are waiting.**
- **Home's globe faces your places and stays where you left it.**

**Vault**

- **A photo is kept in the vault once.** Adding one the vault already holds leaves the vault as it is.

**Everywhere else**

- Smaller refinements throughout.

**This repository**

- All source headers read v2.7.1.

As always: all scanning, detection, encryption and stripping happen locally. No photo, scan result, audit entry or vault item is transmitted.

---

## 2026-11-23 – Version 2.7.0

Save to Vault from any app's share sheet, sealed before the photo leaves the sheet, and a new look for the free theme.

**Share to Vault**

- **Save to Vault in the share sheet.** Share photos to NuDefndr from any app and choose SAVE TO VAULT. They are encrypted at once and appear in the vault the next time it is unlocked.
- **Sealed with HPKE to a key only the vault can open.** The share sheet holds a public key and nothing else (X25519, HKDF-SHA256, ChaCha20-Poly1305), so it can write a sealed photo but never read one back.
- **Every shared photo enters the vault the way every other photo does:** metadata removed by `MetadataStrip`, then sealed to its own record with complete file protection.
- **Waiting photos are written with complete file protection** and kept out of device backups. Each one is written whole and then moved into place.

**Vault**

- **The vault locks again each time you leave it.** Re-lock After Each Visit in Settings is the switch.
- **A photo counts as saved once the vault index is written.** An import that stops short of that leaves no file behind.

**Redaction**

- **High Quality keeps redacted photos sharp at up to 12 megapixels.**
- **If a redacted copy cannot be produced, nothing is shared.**

**Everywhere else**

- **Essential, the free theme, has a new look** in light and dark.
- **Before You Send takes on your theme.**
- **The share check names the place a photo gives away**, from a town list inside the app; nothing is looked up online.
- **Home shows how many photos carry a location** and the places they reveal, on the free tier too.
- **Manage Subscription in Settings opens inside the app.**
- Smaller refinements throughout.

**This repository**

- `Sources/ShareToVault/SharedVaultInbox.swift` is the share sheet's sealing path and the inbox its photos wait in.
- `Sources/LockScreenCamera/LockedCaptureFormat.swift`, `Sources/LockScreenCamera/LockedCaptureInbox.swift`, `Sources/Vault/VaultIntake.swift`, `Sources/Privacy/MetadataStrip.swift` and `Sources/Purchases/PurchaseManager.swift` are updated to the shipping code. All source headers read v2.7.0.

As always: all scanning, detection, encryption and stripping happen locally. No photo, scan result, audit entry or vault item is transmitted.

---

## 2026-11-14 – Version 2.6.9

A Vault Camera on the Lock Screen that seals each photo as it is taken, and vault albums and labels sealed under the vault key.

**Lock Screen camera**

- **Vault Camera on the Lock Screen and in Control Center.** Each photo is sealed the moment it is taken and moves into the vault the next time the vault is opened.
- **Sealed with HPKE to a key only the vault can open.** The camera holds a public key and nothing else (X25519, HKDF-SHA256, ChaCha20-Poly1305), so it can write a sealed photo but never read one back. The whole file header is authenticated data, and the capture time is inside the ciphertext.
- **The private keys live in a keyring sealed under the vault key**, through a subkey derived for that file alone, and stored inside the vault. The camera's key rotates every 30 days.
- **Every capture enters the vault the way every other photo does:** metadata removed by `MetadataStrip`, then sealed to its own record with complete file protection. Waiting captures are kept out of device backups.
- **Pinch to zoom and tap to focus in both vault cameras.** 0.5× on phones with an ultra-wide lens. The volume buttons take the photo.

**Vault**

- **Album names and photo labels are sealed** with ChaCha20-Poly1305 under a subkey of the vault key.

**Scanning**

- **Each free scan covers the last 7 days.**
- **When iOS Sensitive Content Warning is off, NUDEFNDR says so** and takes you to the setting.

**Everywhere else**

- **Widgets and the Live Activity take on your theme** and open the screen they show.
- **On iPad, Home stays on screen** beside whatever you open.
- **Five new Pro app icons.**
- Smaller refinements throughout.

**This repository**

- `Sources/LockScreenCamera/LockedCaptureFormat.swift` is the sealed capture format, `Sources/LockScreenCamera/LockedCaptureKeyring.swift` the keyring that opens it, and `Sources/LockScreenCamera/LockedCaptureInbox.swift` the waiting captures.
- `Sources/Vault/VaultIntake.swift` adds the Lock Screen capture intake. `Sources/Vault/VaultAlbumStore.swift` is the sealed album and label store.
- `Sources/Camera/VaultCameraController.swift`, `Sources/Scanner/SensitiveContentService.swift`, `Sources/Security/Authenticator.swift` and `Sources/Vault/PanicPinStore.swift` are updated to the shipping code. All source headers read v2.6.9.

As always: all scanning, detection, encryption and stripping happen locally. No photo, scan result, audit entry or vault item is transmitted.

---

## 2026-11-04 – Version 2.6.8

Every vault photo is sealed to its own record, Pro runs on Apple's StoreKit with no third-party SDK, and the language chosen in Settings applies to every string.

**Vault**

- **Each encrypted photo carries its item identifier as authenticated data**, so a file is accepted only for the record it was sealed for. Vaults from earlier versions are upgraded on first unlock.

**Security**

- **One grace rule for App Lock.** Leave NuDefndr while it is unlocked and come back within a minute, measured on a clock the date setting cannot move, and no Face ID is asked for. After that the lock screen shows, and a cancelled or failed Face ID stays on it.
- **Instant Lock ends any Face ID already in progress**, so a prompt on screen cannot unlock the app after Instant Lock has locked it.
- **PIN attempts are throttled with an escalating delay** measured on a clock the date setting cannot move, and kept in the Keychain so reinstalling does not reset it. A record that cannot be read is treated as a lockout.
- **PIN credentials are salted PBKDF2-SHA256 at 310,000 iterations**, stored in the Keychain for this device only. Credentials from earlier versions are upgraded at launch.
- Credentials and keys are written in place in the Keychain, so a failed write leaves the previous one intact.

**Billing**

- **Pro runs on StoreKit directly.** Purchases, restore and entitlement checks go through Apple's StoreKit on the device, and the app contains no third-party SDK.
- **The app connects to Apple and to nothing else.** The FAQ is built into the app, in English, Japanese, Thai and Chinese.

**Language**

- **The language chosen in Settings applies to every string** in the app.

**Home**

- **The scan band shows when it last ran**, flagged photos are counted beside the ghost, and the globe sits whole on screen.

**This repository**

- `Sources/Purchases/PurchaseManager.swift` is the StoreKit 2 purchase path, and `Sources/Purchases/ProEntitlementCache.swift` is the cache it feeds.
- `Sources/Vault/VaultIntake.swift` seals each photo to its item identifier. `Sources/Vault/KeychainHelper.swift` and `Sources/Vault/VaultKeyBackup.swift` are updated to the shipping code.
- `Sources/Security/Authenticator.swift`, `Sources/Vault/PinAttemptThrottle.swift` and `Sources/Vault/PanicPinStore.swift` are the App Lock and PIN code.
- `README.md`, `FAQ.md` and `ARCHITECTURE.md` describe the StoreKit purchase path and the per-record vault seal. All source headers read v2.6.8.

As always: all scanning, detection, encryption and stripping happen locally. No photo, scan result, audit entry or vault item is transmitted.

---

## 2026-10-30 – Version 2.6.7

Clean & Share sends a copy of a photo without its location, camera or time details, and NuDefndr is ready for iPhone Duo.

**Clean & Share**

- **Share a photo through NuDefndr** and it shows what the photo gives away: whether it has a location, the camera and the time it was taken. Read from the file on the phone; no place name is looked up.
- **SHARE CLEAN COPY** removes GPS, EXIF, TIFF, IPTC, XMP and camera maker notes, keeps the picture and its orientation, and hands the copy to the iOS share sheet. The original in Photos is not changed.
- **Every clean copy is checked** against an allow-list of harmless layout fields before it is offered. If the check fails, nothing is shared.
- **Nothing from the share sheet is saved to Photos.** Temporary copies are kept with complete file protection and removed afterwards.
- **The audit trail records** the number of photos shared and how many carried a location. Nothing else.

**Home and Results**

- **Since your last visit**: Home shows how many photos were checked since the app was last opened, and the week at a glance.
- **Copies**: Results groups near-identical photos so extras can be cleared. Fingerprints are worked out from small on-device thumbnails, held in memory only and never written anywhere.
- **Old Screenshots** (Pro): a sweep for screenshots past a chosen age.

**iPhone Duo**

- **Fills both displays**, closed on the outer display or open on the inner one, built with the iOS 27.1 SDK.
- **Photo grids size themselves from the space they are given**, not from the device's screen.

**Vault**

- **Restoring a key file checks it against the photos in your vault**, and refuses a key that belongs to a different vault.

**This repository**

- New `Sources/Privacy/MetadataStrip.swift`: the metadata strip the vault and Clean & Share both use.
- `Sources/Scanner/SensitiveContentService.swift`, `Sources/Vault/VaultIntake.swift` and `Sources/Vault/VaultKeyBackup.swift` updated to the shipping code. All source headers read v2.6.7.

As always: all scanning, detection, encryption and stripping happen locally. No photo, scan result, audit entry or vault item is transmitted.

---

## 2026-10-18 – Version 2.6.6

A private globe of your photos with every place named by town, and stricter rules for the Ghost and Distress PINs.

**Location data**

- **A dot-matrix globe** shows every place your geotagged photos and videos were taken. Tap a place to open its photos.
- **Places are named by the nearest town** from a table bundled in the app (Natural Earth, public domain). No coordinate is sent anywhere to look up a name.
- **Videos are covered** as well as photos, and places can be browsed by place, trip or month.

**Look**

- A dot-matrix globe on Home, showing your geotagged places beside the count.
- Dot-drawn feature icons and a globe on the Pro screen.

**Vault**

- **A Ghost or Distress PIN can no longer match the Vault PIN.** Setup refuses it, and under Travel Mode the Vault PIN is always checked first.
- **Settings shows no Ghost or Distress PIN** while the Ghost vault is the one that was opened.
- **The key backup passphrase is never offered to the iOS Passwords app**, so it is not saved on the same phone as the key it protects.

As always: all scanning, detection, encryption and stripping happen locally. No photo, scan result, audit entry or vault item is transmitted.

---

## 2026-10-08 – Version 2.6.5

Every screen in Japanese, Thai and Simplified Chinese, a theme-aware app switcher cover, and a privacy blur that holds at every size.

**Languages**

- **Every screen is available** in Japanese, Thai and Simplified Chinese, including the system permission prompts.

**Privacy**

- **The app switcher cover** takes on your theme, with each theme showing its own ghost.
- **The privacy blur scales with each thumbnail**, so results and vault grids are fully frosted at every size, including on iPad.

**Also**

- Refinements across the MNML theme and the review flow, plus small fixes throughout.

**This repository**

- **Published sources are updated** for 2.6.5: vault key backup messages and subscription plan names are localised in [`Sources/Vault/VaultKeyBackup.swift`](Sources/Vault/VaultKeyBackup.swift) and [`Sources/Purchases/PurchaseManager.swift`](Sources/Purchases/PurchaseManager.swift).

As always: all scanning, detection, encryption and stripping happen locally. No photo, scan result, audit entry or vault item is transmitted.

---

## 2026-09-20 – Version 2.6.4

Clearer scan results, wider scan windows, and a Lifetime tier of its own.

**Scanning**

- **Scan results report their outcome:** flagged, clear, already checked, or nothing in range.
- **Last 90 Days and other windows** include photos edited in that period.
- **Manual scans** hold the screen awake until they finish.
- **Photos iCloud could not deliver** are listed on the home screen.

**Lifetime**

- **Lifetime owners** have their own section, an exclusive app icon, and a copy of nu11VLT.

**Audit Trail**

- **The Audit Trail records** vault key export and restore, photos restored from the vault, paused scans, and clearing the trail itself.

**Also**

- Smaller refinements throughout.

**This repository**

- **Published sources are updated** for 2.6.4, including the Lifetime entitlement in [`Sources/Purchases/PurchaseManager.swift`](Sources/Purchases/PurchaseManager.swift).

As always: all scanning, detection, encryption and stripping happen locally. No photo, scan result, audit entry or vault item is transmitted.

---

## 2026-09-11 – Version 2.6.3

Refinements to locking and the vault, and refreshed Terminal and Pixel themes.

**Locking**

- **Instant Lock** closes any open screens, sheets and the camera as it locks the app.
- **App Lock** closes open screens and sheets when it engages.
- **Face ID** is offered once each time you return to a locked app; Unlock is always there to try again.
- **The privacy cover** stays in place while Face ID unlocks the app.
- **The Instant Lock control** uses the ghost mark.

**Vault**

- **Locking the vault** ends any unlock that is still in progress.
- **Adding photos** stops cleanly if the vault locks part-way through: nothing from that import is kept, and the photos stay in your library.

**Themes**

- **Terminal and Pixel** are refreshed to match the rest of the app.

**Also**

- Smaller refinements throughout.

**This repository**

- **The vault's intake path is published** at [`Sources/Vault/VaultIntake.swift`](Sources/Vault/VaultIntake.swift): metadata removal with ImageIO, sealing with ChaCha20-Poly1305, and writing with complete file protection.
- **Published sources are updated** for 2.6.3.

As always: all scanning, detection, encryption and stripping happen locally. No photo, scan result, audit entry or vault item is transmitted.

---

## 2026-09-02 – Version 2.6.2

A camera that shoots straight into the vault, and the source for it.

**New in 2.6.2**

- **Vault camera.** A photo taken in NuDefndr goes into the encrypted vault as it is taken. It is never written to the photo library, so unlike vaulting an existing photo there is no original left behind to find and delete — and no thirty days in Recently Deleted. The capture session is published in full at [`Sources/Camera/VaultCameraController.swift`](Sources/Camera/VaultCameraController.swift), because the claim is a negative one and the only useful way to make it is to let you check that `PHPhotoLibrary` does not appear.
- **The same intake as everything else.** Captured photos go through the one path library imports already use — metadata stripped, then sealed with ChaCha20-Poly1305 and written with complete file protection. That path was two copies of itself before this release; it is now one, so the metadata guarantee cannot hold for imports and quietly lapse for captures.
- **Reached from the vault.** The camera opens from the vault's own controls, and from the empty-vault screen a new user lands on. It requires an already-open vault and never opens one itself — it is not a second way in past the lock.
- **A rating prompt, at most once a year** — and never while the app is in any of its reduced-visibility states, because a system alert naming the app defeats the point of them.

**Also fixed**

- **Two controls showed their internal names.** One appeared as `REDACT_AND_SHARE` on the Terminal and Essential themes; the other showed `TRAVEL_MODE_ENABLE_FAILED` to English users while the Japanese, Thai and Chinese translations were correct.

---

## 2026-08-25 – Version 2.6.1

A vault and location release: encrypted vault thumbnails, a vault that reports its own state, and location data you can clean one place at a time.

**New in 2.6.1**

- **Encrypted vault thumbnails.** Grid thumbnails were written to the app container as ordinary JPEGs and wiped whenever the app was backgrounded — readable copies of vault photos, on disk, for as long as the app was open. Each one is now sealed with ChaCha20-Poly1305 under a subkey of the vault key (HKDF-SHA256), so they can survive a lock without being readable: locking releases the key that opens them. Reopening the vault is also far quicker, at 0.6 ms per thumbnail against 21.6 ms to decrypt and downsample from scratch. Updating deletes any unencrypted thumbnails an older version left behind. **This means ARCHITECTURE.md's "no plaintext copy of a vault photo is written anywhere" was not true before this release. It is now.**
- **Vault health.** Item count, size on disk, whether your key is backed up, and when the vault was last opened. Nothing is decrypted to produce it, and it is not shown before you authenticate.
- **Key-not-saved notice.** The vault now tells you when no key backup exists, where you are actually looking at the photos a lost device would take with it.
- **Location cleaning, by place.** Geotagged photos are grouped into the places you have been, and you choose which places — or which photos within a place — to strip. Grouping is computed on-device from coordinates, with no geocoding request, which is why places are described by extent and date rather than by name. An interrupted clean is reconciled at next launch and recorded in the audit trail. GPS removal cannot be undone, and the confirmation itemises what it will change.
- **After a scan.** When a scan flags something new, the app says the photos are still in your library and offers to take you to review them.

**Also fixed**

- **Completed-scan report on every theme.** MNML replaces the home screen wholesale, so it never reached the view that reports a finished scan — and because the pending report is cleared once read, it was lost rather than delayed.
- **Free-tier Settings** showed a substitute screen listing Pro features instead of the settings a free user can change.
- **Display type alignment.** Values falling back to the monospaced face sat roughly 14pt above the label they belong to; this affected every non-Latin translation.
- **Vault lock screen** read "VAULT SECURED" above "147 ITEMS SECURED". The count line now states the count only.
- **Home scanned count** reported the last run rather than the library, so an incremental scan with nothing new displayed zero.
- **Light mode.** Band surfaces were drawn in each theme's page colour, leaving them no ground to sit on, and several controls carried dark-mode values into the light path.

As always: all scanning, detection, encryption and stripping happen locally. No photo, scan result, audit entry or vault item is transmitted. [FAQ.md](FAQ.md) lists what does go out.

---

## 2026-08-16 – Version 2.6.0

An interface release: NuDefndr's whole app gets a new flat band design — full-bleed rows, no borders or corners, one accent-filled element per screen.

**New in 2.6.0**

- New flat band interface across every theme, including new theme MNML.
- Settings, the Results/Review action footers, and the Vault unlock control redesigned to match.
- Replaced the floating system back button with an in-row chevron; the edge-swipe-back gesture is preserved.
- Rebuilt DE-AD's typeface scaling, previously inconsistent down to sub-pixel strokes.
- Redesigned selection and redaction markers.

As always: all scanning, detection, encryption, and stripping happen locally on your device. Nothing is sent to a server.

---

## 2026-08-11 – Version 2.5.9

A usability release, with two corrections worth stating plainly: a paid feature that kept working after people stopped paying for it, and a way the Vault PIN could be replaced by someone who did not know it.

**New in 2.5.9**

- **Direct Vault import:** photos could previously only reach the Vault through the review screen after a scan, or via the share extension. That works if the app agrees with you about which photos are sensitive, and not otherwise — anyone who already knew which photo they wanted protected had to run a full library scan and hope. You can now pick photos straight into the Vault from your library. Import runs through the same path as the review flow, so it inherits full-resolution intake, EXIF and GPS stripping, audit logging, and the Travel Mode guard rather than re-implementing any of them. You choose whether the originals stay in Photos.
- **Free tier presentation:** Pro features in Settings rendered as a column of individually locked rows — seven consecutive ones in Vault, five in Scanning — which buried the settings a free user can actually change. Each section now shows its Pro features as a single named group. Nothing is hidden: every feature is still listed by name, because a free user is entitled to know exactly what the paid tier contains.
- **Vault PIN change now requires the current PIN.** Previously the "Change Vault PIN" control dropped into the same form used to set one for the first time, and did not ask for the existing code. Anyone with the unlocked phone could therefore replace the Vault PIN with one of their own. The owner would not necessarily find out: because an incorrect PIN behaves the way it does, they would arm Travel Mode later, enter what they believed was their code, and be shown a plausible result. Changing the PIN now requires the current one, and is rate-limited by the same attempt throttle as every other PIN entry.
- **Premium themes now follow the subscription.** Themes are a Pro feature, but the selected theme was stored as an ordinary preference with nothing checking entitlement — so a lapsed subscriber kept using a paid theme indefinitely. It was the only Pro feature that carried on working after the entitlement ended. The rendered theme now falls back to Essential without an active subscription, in the app and in the home-screen widget. The choice itself is preserved rather than erased, so resubscribing restores it.
- **Travel Mode refinements:** arming now confirms what it changes before it takes effect, rather than switching silently. PIN fields show how many digits have been entered, matching the vault pad. The attempt-throttle lock-out now counts down live; it previously displayed a fixed number of seconds that never moved, which at the top of the escalation ladder meant an unchanging "3600 seconds" for an hour.
- **Panic PIN is now the Ghost PIN.** A rename only — the feature, the stored credential, and the behaviour are unchanged. "Panic" announced itself in a settings list, and sat one row from "Distress PIN" while meaning something entirely different. Two near-synonyms for two features with opposite consequences is a poor thing to rely on remembering under pressure.
- **Purchase and restore reporting:** Restore Purchases now states its outcome. A restore that completes but finds no purchase on the signed-in Apple Account — the most common result — previously changed nothing on screen and was indistinguishable from a control that did not work. Store errors are now reported in terms of what to do next rather than as raw framework text. Subscription status in Settings also now reflects the current entitlement rather than the one read at launch.
- **Documentation:** the in-app FAQ gains entries for Travel Mode, the Ghost PIN, the Distress PIN, vault key backup, key recovery, and document detection.

As always: all scanning, detection, encryption, and stripping happen locally on your device. Nothing is sent to a server.

---

## 2026-07-25 – Version 2.5.8

A security and honesty release: a mode for higher-risk situations, a fix for what the app switcher could reveal, full-quality Vault storage, and telling you the whole truth about deletion.

**New in 2.5.8**

- **Travel Mode (Pro):** an optional posture for situations where the phone might leave your hands unlocked. While it is on, the Vault opens only with a PIN you choose — biometrics will not open it. A face can be pointed at a camera; a code you have not said out loud cannot. Travel Mode also hides the vault button, forces Ultra Stealth, and suppresses the scan Live Activity, so nothing about the app advertises that a vault exists. Turning it off requires the same PIN. As with our other protections for people under pressure, the precise behaviour when an incorrect PIN is entered is deliberately underspecified — that opacity is part of the protection.
- **App-switcher privacy:** iOS snapshots every app when it leaves the foreground and uses that image as the app-switcher thumbnail. Previously that snapshot could capture an open Vault, meaning vault contents were visible from the switcher without unlocking anything. The app now covers itself with an opaque screen the moment it stops being active — unconditionally, for every user, independent of App Lock, subscription status, and the vault's own lock state. Applied per presentation layer, including the full-screen photo viewer, which renders above the main view hierarchy.
- **Full-quality Vault storage:** photos entering the Vault were being taken from the scanner's image pipeline, which downscales to 1536px and re-encodes as JPEG to keep scanning fast. That is right for analysis and wrong for archival — a 12-megapixel photo lost roughly 85% of its pixels, and anyone who deleted the original after vaulting lost that quality permanently. Vault intake now takes the asset's original bytes, at full resolution, with no re-encode. EXIF and GPS stripping still runs, and now refuses to fall back to unstripped data if it fails. Photos vaulted before 2.5.8 are unaffected and remain at their stored resolution.
- **Vault key reminders:** the app now tells you when your vault key has not been backed up, both at the moment you first vault photos and in Vault settings. Key backup shipped in 2.5.7, but nothing pointed you at it — and an iCloud restore brings back the encrypted files without the device-bound key that opens them.
- **Sharing check hardening:** the share-sheet check previously examined only the first photo of a multi-photo send, and did not appear at all when more than one photo was selected. It now checks every photo. It also no longer fails open: if Apple's Sensitive Content Warning is disabled in iOS Settings the analyzer reports everything as clean, which was indistinguishable from a genuine all-clear. The check now reports that it could not verify your photos rather than implying they are safe.
- **Recently Deleted disclosure:** deleting a photo has never been instant on iOS — the system keeps it recoverable in the Recently Deleted album for up to 30 days. NuDefndr now says so plainly after every removal, and offers a shortcut into Photos so you can empty Recently Deleted and make it final. We would rather tell you about a platform limitation than let a false sense of finality stand.
- **Metadata-free Vault guarantee:** photos entering the Vault are explicitly passed through the same EXIF/GPS stripping engine used by the Location Cleaner before encryption, and the stripper is now verified against HEIC as well as JPEG — HEIC being the format most iPhones actually produce.
- **VoiceOver support for protection state:** the ghost's eye color carries scan and protection state throughout the app — which excluded VoiceOver users and anyone with color-vision deficiency. The home hero card, protection widgets, vault status headers, and the scan Live Activity (including the compact Dynamic Island states) now describe their state as text to assistive technologies.
- **Corrected cipher disclosure:** several screens described the Vault's encryption as AES-256. The Vault has always used ChaCha20-Poly1305 with a 256-bit key. Both are strong, but the label was wrong, and a transparency project that misstates its own primitives is worth less than one that corrects itself. Every surface now names the cipher accurately. (The separate key-backup file format does use AES-GCM to wrap the exported key — that part was always correct.)
- **Interface consistency:** square-cornered themes no longer show rounded card surfaces, plus wider translation coverage and internal cleanup.

As always: all scanning, detection, encryption, and stripping happen locally on your device. Nothing is sent to a server.

---

## 2026-07-14 – Version 2.5.7

A security-focused release: stronger protection for high-risk situations, and a way to recover your vault if a device is lost or reset. As always, everything runs on-device — nothing is uploaded.

**New in 2.5.7**

- **Vault Key Backup & Recovery (Pro):** your vault key is device-bound (`kSecAttrAccessibleWhenUnlockedThisDeviceOnly`), which is the right default for security — but it also means a lost or reset phone can lock you out of your own vault forever. You can now export a recovery key, wrapped with a passphrase you choose (PBKDF2-SHA256, 600k iterations, then AES-GCM), to a `.nudefndrkey` file you store wherever you like. It is fully air-gapped — nothing is uploaded — and useless to anyone without the passphrase. Import it on a new device to restore access.
- **Hardened duress protections (Pro):** additional safeguards for high-risk situations. The optional secondary PINs are now stored as salted PBKDF2-SHA256 credentials in the Keychain (previously an unsalted hash), so they can't be lifted from a device backup and brute-forced; existing setups upgrade automatically, with no risk of lockout. 2.5.7 also adds an optional last-resort safeguard, gated behind a completed key backup so it can never be triggered as an accidental data-loss trap. We keep the exact behaviour of these features deliberately underspecified — for tools meant to protect you under pressure, that opacity is part of the protection.
- **Ambient status surfaces:** Lock Screen widgets, a Protection widget that matches your selected theme, the ghost mascot within the Ghost theme itself, and a branded Instant Lock control.
- **Clearer action confirmations** after photos are moved to the Vault, deleted, or cleared.

**Transparency repository**

- Published [`Sources/Vault/VaultKeyBackup.swift`](Sources/Vault/VaultKeyBackup.swift) — the passphrase-wrapped, upload-free vault key export/import — and added it to the "Verify It Yourself" table.

As always: all scanning, detection, encryption, and recovery happen locally on your device. Nothing is sent to a server.

---

## 2026-07-09 – Version 2.5.6

Our biggest feature release in a while. As always, every one of these runs entirely on-device — nothing here sends your photos, documents, or location anywhere.

**New in 2.5.6**

- **Live Scan Activity:** watch a scan progress in real time from the Dynamic Island and Lock Screen, fronted by the NuDefndr ghost — its eyes change color with the scan state (scanning, paused, done). The completed state now lingers briefly so fast scans don't vanish before you notice them.
- **Documents & IDs detection (opt-in):** on-device text recognition flags photos that expose payment cards, passports and other IDs, IBANs, SSNs, and credential phrases. It is deliberately conservative — every hit requires a structural check (card Luhn checksum, IBAN mod-97, passport machine-readable zone) so ordinary receipts, menus, and screenshots don't flood your results. Off by default, and nothing is uploaded.
- **Instant Lock:** instantly lock the whole app behind Face ID — from Control Center, the Action Button, or Siri — even if App Lock isn't enabled. The app stays locked until you re-authenticate.
- **Protection widget:** a Home Screen widget showing your protection status at a glance.
- **Location Audit & Cleaner:** find photos that still carry GPS location data and strip it.
- **Metadata stripping:** remove EXIF and other embedded metadata.
- **Auto-Redact:** automatic redaction suggestions for sensitive regions before you share.
- Refreshed app icon (the ghost) plus a set of alternate icons, and a round of Settings, Results, and Vault UI polish.

As always: all scanning, detection, and redaction happen locally on your device. Nothing is sent to a server.

---

## 2026-06-29 – Version 2.5.5 (supersedes 2.5.4)

An update on the 2.5.4 situation: after the resubmitted 2.5.4 sat in the review queue for over four days with no movement, we decided to stop waiting. Rather than hold the fixes back, we're shipping **2.5.5** as a fresh submission. It includes everything from 2.5.4 plus a round of UI and stability work — the two releases are rolled into one, so nothing from 2.5.4 is lost.

As always: nothing about how your data is handled has changed. All analysis stays on-device.

**New in 2.5.5**

- Themes: refined Terminal, Pixel & Tactical visuals for a sleeker, more premium look
- Display: fixed dark-only themes (Terminal / Pixel / Tactical and others) that could render a washed-out white card under Light Mode — they now stay correctly dark regardless of system appearance
- Layout: tightened the home screen so the cards and bottom navigation fit cleanly on larger iPhones (Pro Max)
- Onboarding: refreshed the welcome sequence
- Performance and stability improvements

**Carried over from 2.5.4** (full detail in the 2.5.4 entry below)

- Redesigned paywall with a dedicated unlock action
- Modernized full-screen Vault viewer (restore / share / delete)
- Live encrypted storage usage on the Vault and App Lock screens
- Theme-aware redaction controls with surfaced export errors

---

## 2026-06-25 – Status: v2.5.4 still in review

A quick transparency note for anyone wondering where 2.5.4 went.

We submitted on June 24. Two days later, App Review came back — not with anything wrong in the app, but with the *text* of our App Store listing. The same description and keywords that have shipped without issue across roughly our last 20 updates over the past three months were, this time, flagged. App Review consistency remains an adventure.

To be clear: **nothing about the app, its features, or your data has changed.** This is purely store-page wording. We've revised the listing, resubmitted, and we're back in the queue waiting on a re-review.

We'll update here the moment it goes live. Thanks for your patience.

---

## 2026-06-24 – Version 2.5.4

- Vault: lock screen displays live encrypted storage usage, computed from on-disk file sizes without decrypting vault contents
- Vault: fixed a thumbnail/viewer desync — the paginated items loader cache is now keyed on the item set (count + id hash) rather than only sort/filter, so add/delete/restore can no longer serve a stale list
- Vault: modernized full-screen photo viewer (position counter, capture date, themed Restore / Share / Delete bar) with explicit restore confirmation
- App Lock screen security status capsule (cipher / biometric / on-device), consistent with the Vault lock screen
- Redaction editor: theme-aware controls and surfaced export errors that previously failed silently
- Removed non-functional repeating animations across themed components
- Performance and stability improvements

---

## 2026-06-11 – Version 2.5.3

- Redesigned Vault, Results & Review - cleaner in every premium theme
- Scan results now appear right on the home screen status card, embedded
- New adaptive photo grids (2–4 columns) with clearer actions
- Share redacted enhancements for premium themes
- "Ignore" is now "Mark Safe" - clearer what it does
- Polish and bug fixes

---

## 2026-05-31 – Version 2.5.2

- Ephemeral decryption keys: automatic RAM purge on scene phase transition
- Optimized background timeout before volatile memory scrubbing
- Zero-persistence architecture: no decrypted data survives app suspension
- Enhanced PIXEL and TERMINAL premium theme rendering
- Settings UI refactor: tabbed interface (Security/UI) for improved navigation hierarchy
- Internationalization improvements: refined onboarding flow and translation accuracy
- Canvas rendering optimizations with reduced draw cycle overhead

---

## 2026-05-23 – Version 2.5.1

- Scanning and vault performance optimizations
- Improved image viewing, zooming, caching, and rendering responsiveness
- Added Settings search for faster navigation
- Added two new Premium themes: Pixel Ghost and Terminal
- Full app-wide custom theming enhancements for all premium themes
- Enhanced onboarding flow and refined overall UI consistency
- Redaction editor fixes with improved reliability and style selection
- Reduced memory usage and visual overhead across themed components
- General stability improvements, UI refinements, and bug fixes

---

## 2026-05-09 – Version 2.4.2

- Faster batch scanning with optimized image processing
- Improved scan scheduling and incremental detection reliability [Pro]
- Enhanced background scan stability / outlier timeouts resolved [Pro]
- Audit Trail is now available from the Info page [Pro]
- Fixed Audit Trail URL
- Minor fixes and performance refinements

---

## 2026-05-07 – Version 2.4.1

- PhotoLibrary architecture refactor with improved component separation
- Fixed thread safety issues in background scan operations (MainActor enforcement)
- Reduced iCloud asset timeout from 20s to 10s for faster scan progression
- Removed verbose debug logging from scan execution hot paths
- DeAd theme visual enhancements [Premium]
- Settings & Info page layout improvements with better readability
- FAQ page redesign with section-specific color coding
- Interactive Audit Trail demo website [accessible from Info page & dro1d.org / nudefndr.com]

---

## 2026-04-16 – Version 2.3.4

- Audit Trail [Pro]:
- Audit trail now logs data export events with file size and format
- Enhanced audit logging with IPv6, failed auth tracking, image IDs and app version changes
- Improved vault performance for larger datasets (50+ items)
- Info page now shows app version, build number, and device/iOS details

---

## 2026-04-08 – Version 2.3.3

- Audit Trail [Pro]:
- Comprehensive security logging system tracking all scan operations, vault access events, and settings changes. Real-time event logging with severity filtering, category-based organization. Biometric authentication required to clear logs. Detailed metadata inspection.
- Data export available as plain txt or formatted csv.
- ProMotion Vault Engine [Pro]: 
- Re-engineered for speed. Asynchronous loading and advanced caching for stutter-free scrolling.
- Settings redesign & theme enhancements
- Rebuilt modular interface with improved navigation and color-coded security categories.

---

## 2026-03-28 – Version 2.3.2

- Advanced Time Range Scanning [Year and quarter-based]
- Batch processing with progressive result saving
- Improved Self-healing scan technology & auto-recovers from interruptions
- Enhanced scan control feedback and affordances
- iCloud photo timeout handling with retry mechanism
- Vault toggle on/off on home screen
- App interface & theming enhancements throughout

---

## 2026-02-20 – Version 2.3.1

- Swipe navigation added across the app for more natural movement between screens
- Multiple performance improvements - faster browsing, smoother scrolling, and reduced battery usage
- Optimized photo scanning and results (results & review pages) loading for significantly improved responsiveness
- Improved memory usage and storage calculation accuracy
- New premium app icons (8 designs) available in Settings
- Some speed & stability improvements and bug fixes

---

## 2026-02-16 – Version 2.2.5

- Faster thumbnail loading with improved performance
- Enhanced privacy controls on Results & Review screens
- Share Redacted now respects blur settings (Pro)
- UI refinements and bug fixes

---

## 2026-01-30 – Version 2.2.4

Bug Fixes:
- Fixed pause/resume functionality on some devices - scans now correctly save progress and resume from where you left off instead of restarting
- Improved scan progress accuracy when pausing mid-scan
- Removed additional progress indicator during active manual scans for cleaner UI

Performance Improvements
- Significantly faster incremental scanning - intelligently skips already-analyzed photos
- Optimized scan state persistence for better resume reliability

---

## 2026-01-22 – Version 2.2.3

**App Store Release**
- Enhanced background scan speed & efficiency - NuDefndr now automatically detects new photos and runs incremental scans
- Stuck Scans: Fixed outlier issue (diagnosed on 14 Pro) where scans could get stuck at 0%
- Added auto-recovery and "Clear Scan State" option in Settings ->Advanced
- Improved FAQ & translations

---

## 2026-01-18 – Version 2.2.2

**App Store Release**
- Added in-app status checker to verify Sensitive Content Warning setup
- Improved FAQ and setup instructions with visual guide during onboarding
- Fixed localization in Smart Scan settings
- Reminder: Enable "Sensitive Content Warning" in Settings → Privacy & Security

---

## 2026-01-14 – Version 2.2.1

**App Store Release**
- Vault performance upgrade: faster scrolling, huge memory reduction, smoother loading
- Instant thumbnail loading with smarter caching and better battery efficiency
- Clearer iCloud photo handling with better scan progress feedback
- Faster redaction processing with improved accuracy and new sharing options
- Added Chinese, Japanese, and Thai languages

---

## 2026-01-09 – Version 2.1.6

**App Store Release**
- Introduced Essential theme: softer, friendlier design with better light mode support
- UI polish and refinements across the app
- Enhanced scan progress view showing items found in real-time
- Improved Settings & Info page descriptions
- Refined & optimized onboarding flow

---

## 2025-12-28 – Version 2.1.5

**App Store Release**
- Added two new premium themes: Cyber and De-Ad with theme-specific visuals
- Improved home screen layout and visual hierarchy
- Enhanced vault status visibility with themed unlock button
- Reduced excess padding for cleaner layout on Pro Max
- Revamped onboarding experience with theme-aware launch animations
- Removed haptics from non-interactive animations

---

## 2025-12-22 – Version 2.1.4

**App Store Release**
- New flexible Monthly Access protocol added
- Redesigned upgrade screen
- Optimized app memory calculation logic
- Reduced latency for system diagnostics initialization
- Enhanced contrast for navigation controls in Dark Mode
- Feature status indicators now color-coded by category

---

## 2025-12-19 – Version 2.1.3

**App Store Release**
- Universal accessibility: VoiceOver support, Dynamic Type, Reduce Motion, High Contrast
- Faster vault thumbnail loading with enhanced caching
- Reduced layout calculations for smoother scrolling
- Home page background optimizations for lower battery usage
- Quick Search in Settings to find any setting instantly
- Vault Metrics: Pro users can display item count (off by default)
- FAQ completely redesigned with organized sections
- Vault lock screen displays real-time security metrics

---

## 2025-12-15 – Version 2.1.2

**App Store Release**
- Visual architecture overhaul: Pro Command Center with modular grid system
- New "System Status" hero monitor with active pulse animation
- Full-width "Initiate Scan" button for rapid engagement
- Configuration options relocated to Hero Card (Pro)
- Weekly Cycles: Free tier scanning now on weekly reset cycle
- Fixed layout jitter on scan triggers
- Dynamic pluralization for remaining scan counters

---

## 2025-12-08 – Version 2.1.1

**App Store Release**
- Jailbreak Defense: Multi-layer integrity system with 40+ checks
- Detection Engine: filesystem sweeps, sandbox tests, runtime analysis
- New full-screen warning view and persistent vault banner
- Configurable toggle under Settings → Security & Privacy
- Confidence-based risk scoring (Low → Certain)
- All analysis stays fully on-device
- Panic PIN flow improvements with technical breakdown
- Launch Animation toggle (Premium): optional boot animation bypass

---

## 2025-12-05 – Version 2.0

**App Store Release**
- Incremental scanning engine: 5-10× faster scans using timestamp skipping
- Manual and auto scans share unified completion state
- Range Logic: older assets skipped, modified items always re-analyzed
- Complete UI redesign for Home, Info, and Settings across all themes
- Background scheduling stabilized with strict single-request logic
- Expanded diagnostic logging with ISO-8601 precision

---

## 2025-11-30 – Version 1.6.8

**App Store Release**
- Privacy Blur: interface obfuscates when entering App Switcher
- Modular Command Deck: 3-Capsule Layout for rapid data assessment
- Tactical Controls: Cyber-Glass aesthetic buttons
- Zero latency: refactored architecture for instant responsiveness
- Metal Rendering: GPU-accelerated background grids
- Vault visual upgrade: new lock screen with seamless biometric flow

---

## 2025-11-19 – Version 1.6.7

**App Store Release**
- Auto-scan performance improvements (Premium)
- Fixed styling issues on home page & Review Screen
- Bug fixes & minor performance tweaks

---

## 2025-11-17 – Version 1.6.6

**App Store Release**
- Fixed frozen "Last Scan" timestamp (now updates in real-time)
- Redesigned Vault lock screen with cleaner aesthetic
- Improved Home screen status card, Results and Review screens

---

## 2025-11-15 – Version 1.6.5

**App Store Release**
- Smarter Auto-Scanning: perfect incremental scanning for Pro users
- Auto-scans and manual scans no longer interfere
- New adaptive catchup mode prevents gaps from iOS background delays
- Enhanced Premium Themes with improved polish
- Performance and stability improvements

---

## 2025-11-11 – Version 1.6.4

**App Store Release**
- Vault: Smart Sorting & date filters (Premium)
- Vault: Enhanced selection with stored last sort/filter choices (Premium)
- New Tactical and Ghost themes (Premium)
- Stealth enhancements & optional status-bar hiding (Premium)
- Themed launch animations (Premium)
- FAQ & Onboarding: updated and revised

---

## 2025-11-07 – Version 1.6.3

**App Store Release**
- Stealth theme (Premium): minimal tactical interface in pure blacks and grays
- Advanced Redaction Toolkit (Premium): Heavy Blur, Pixelate, Black Box options
- Safe sharing via AirDrop with redacted images
- Scans & review actions now limited for free users

---

## 2025-10-24 – Version 1.6.2

**App Store Release**
- iOS 26 compatibility updates
- UI enhancements
- Background scan optimizations
- Bug fixes

---

## 2025-08-31 – Version 1.6.1

**App Store Release**
- Faster thumbnail loading on newer devices (iPhone 15 Pro+)
- Optimized memory usage and smoother scrolling
- New Pro Feature: Share heavily redacted versions via AirDrop
- Clearer "Previously Scanned" messaging
- Better network efficiency for iCloud Photos users
- Improved scan completion detection

---

## 2025-08-27 – Version 1.5.9

**App Store Release**
- "NEW" items persist correctly until viewing results
- Faster thumbnails, UI polish, bug fixes

---

## 2025-08-14 – Version 1.5.8

**App Store Release**
- Enhanced UI & refined Pro experience with premium visual treatments
- Vault & Scan Results enhancements
- PANIC_PIN lockdown & UI enhancement
- Performance improvements & bug fixes

---

## 2025-08-11 – Version 1.5.7

**App Store Release**
- Improved Options Menu: more compact and polished
- Better Background Task Logic: reduced over-scheduling
- Optimized performance and app stability
- Visual consistency: unified design across Settings, FAQ, and Info

---

## 2025-08-06 – Version 1.5.6

**App Store Release**
- Auto-scan now scans last 24 hours (changed from 7 days) for efficiency (Premium)
- Fixed Face ID app lock system on some models
- App lock: re-added 60-second grace period
- Instant Premium feature activation after purchase
- Improved toast notification system reliability
- Enhanced button alignment in home screen scan interface

---

## 2025-08-04 – Version 1.5.5

**App Store Release**
- Refined Home Screen with sleek Options menu
- Redesigned Settings: cleaner layout, color scheme picker, clearer toggles
- Smart-Scan & Scan_Range quick toggles in Settings
- Performance boosts: faster thumbnails, improved haptics
- Background Auto-Scan runs even when app is closed (within iOS limits)

---

## 2025-07-14 – Version 1.5.4

**App Store Release**
- Smart Scan Targets: Favorites, Selfies, Screenshots, Panoramas, custom albums
- Camera-Only Scan: exclude social media saves and screenshots
- Custom Album Selection for precise analysis
- Improved thumbnail quality
- Refined UI with better visual feedback and loading states

---

## 2025-07-04 – Version 1.5.3

**App Store Release**
- Concurrency optimized for paused manual scans / auto scan discardment
- Compact layout improved while manual scan is paused / in progress
- Bug fixes

---

## 2025-06-26 – Version 1.5.2

**App Store Release**
- Auto-Scan Toast (Premium): quick banner for background scan completion
- Smarter Fresh-Start: cancelling specific range scan guarantees full sweep next run
- Found & Processed counts visible on home screen for paused scans

---

## Earlier Releases

For app versions prior to 1.5.2 (pre-June 2025), see the [App Store listing](https://apps.apple.com/app/nudefndr/id6745149292).

---

## Repository Documentation Updates

### 2026-08-26

**Corrections**

- **The 2.6.1 notes described the wrong release.** They summarised it as theme and text fixes. The release is the encrypted thumbnail cache, vault health, the key-backup notice, the rebuilt Location Cleaner and the post-scan prompt — including that vault thumbnails were previously written unencrypted. Rewritten from the shipped code.
- **Published the code behind both network requests.** `PurchaseManager.swift`,
  `ProEntitlementCache.swift`, `FAQDocumentStore.swift` and `FAQWebPage.swift` are
  now in `Sources/`, so the claim that RevenueCat is used for entitlements and
  nothing else is readable rather than assertable. FAQ.md states what that does and
  does not prove.
- **ARCHITECTURE.md gained a Network section**, listing what leaves the device in one place. The FAQ screen now loads the FAQ from the website rather than shipping a second copy, which adds a request; it is listed there and in FAQ.md.
- **Four published files were not the app's code.** `ScanResult.swift`,
  `ContentAnalyzer.swift`, `KeychainManager.swift` and `VaultEncryption.swift`
  named types that do not exist in NuDefndr — they were written for this
  repository to illustrate the mechanism, while the README told you to "read the
  file, not just the description". They have been replaced with the real
  `SensitiveAsset`, `SensitiveContentService`, `KeychainHelper` and
  `KeyDerivation`, under their real names.

  Two of the removed files understated the app. `ContentAnalyzer` showed a single
  analysis pass where the app runs two, the second on a re-scaled image, so the
  published code implied lower detection sensitivity than ships. It also declared
  `@available(iOS 17.0, *)` for an app that requires iOS 18.
- **The published key-backup file was weaker than the shipping one.** Its recovery
  path took the PBKDF2 iteration count out of the `.nudefndrkey` file and used it
  unchecked; the app bounds it to between 100,000 and 5,000,000 and rejects
  anything outside, so a tampered file cannot lower its own work factor. The
  published `BackupFile` was also missing the `root` field, meaning a file written
  by the published code would have been rejected by the real importer. It is now
  the shipping file.
- **Published files are now generated from the shipping source**, with debug-only
  branches resolved to the release build so that what is published is what runs.
  `DocumentDetectionService.swift` regained the Japanese, Thai and Chinese
  credential and identity keywords that the earlier hand-trimmed copy had dropped.

### 2026-07-26

**Corrections**

A review of this repository against the shipping code found several claims that
were wrong or overstated. Correcting them in public, because a transparency
project that misstates its own behaviour is worth less than one that fixes it.

- **"Zero network activity" was false.** The README and FAQ claimed the app was
  100% offline with zero network activity. NuDefndr validates App Store
  subscriptions through RevenueCat, which makes requests on launch and whenever
  entitlements are checked. It sees an anonymous subscriber identifier and
  entitlement status — no photos, no scan data — and it remains the app's only
  outbound traffic, with no analytics SDK, crash reporter or tracking. But
  "zero network activity" was not true and is now stated accurately.
- **"Vault paths are explicitly excluded from iCloud backups" was false.** No
  backup-exclusion attribute is set; encrypted vault files can appear in a
  backup. The protection is that the *key* is
  `kSecAttrAccessibleWhenUnlockedThisDeviceOnly` and never syncs, so restored
  ciphertext cannot be opened — which is why Key Recovery exists. The
  CHANGELOG already described that behaviour correctly; the README and
  ARCHITECTURE contradicted it.
- **PBKDF2 iteration counts were wrong and understated.** The docs cited 100,000
  iterations as the app's key derivation. The vault key is not derived at all —
  it is random and Keychain-stored. Production PBKDF2 is 310,000 iterations for
  PIN credentials and 600,000 for key-backup passphrase wrapping. The published
  `VaultEncryption.swift` helper that carries the 100,000 figure is not the
  vault's key path and is now annotated as such.
- **Removed incorrect terminology.** "Hardware-level tamper detection"
  (Poly1305 is a software MAC), "forward secrecy" (there is no session key
  exchange; vault files use one long-lived key), "keys… bound to the physical
  hardware" (a Keychain accessibility class, not Secure Enclave), and "zero disk
  persistence" for a key that is deliberately persisted in the Keychain.
- **Audit Trail description corrected.** It was described as an "immutable
  ledger" that is "strictly append-only". It is a JSON file in the app
  container, it can be cleared from within the app behind Face ID, and anyone
  with filesystem access could alter it. It is a personal record, not forensic
  evidence.
- **Background-scan guidance corrected.** The FAQ previously suggested turning
  App Lock off to diagnose background scans. App Lock does not gate background
  scans; iOS scheduling budgets do. No one should be advised to weaken a
  security setting as a troubleshooting step.

### 2026-01-16

**Transparency Repository**
- Added SENSITIVE_CONTENT_WARNING.md with setup/testing guidance
- Added availability helper documentation in ContentAnalyzer
- Added "What's New" section to README
- Added system integration section to ARCHITECTURE
- Added FAQ entries for Sensitive Content Warning
- Minor docs polish

**Security**
- No changes in data collection (still zero network), no new telemetry