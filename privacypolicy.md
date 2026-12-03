# Moonpetal Privacy Policy

**Last updated:** December 3, 2026
**Applies to:** Moonpetal (Android and Linux desktop builds), version 1.0.0+1

Moonpetal is a private, on-device period tracker. Privacy is a product constraint, not a setting: your log entries stay on your device, and the app has no account, no cloud, no analytics, and no network calls. This policy describes what the app stores, what it does not collect, and the small amount of information that Google Play handles as part of distributing the app.

## The short version

- Everything you enter stays in your device's local storage.
- Moonpetal has no accounts, no servers, no cloud sync, no analytics, and no crash-reporting code of its own.
- The shipped release build requests no internet permission and makes no network calls.
- Nothing is transmitted automatically. The only way data leaves your device is when you explicitly export a backup file.
- The app is open source: <https://github.com/DECSolutionsGroupLLC/Moonpetal>.

## Information stored on your device

Moonpetal keeps a single human-readable JSON document (`moonpetal.json`) in the app's own documents directory on your device. It contains only what you choose to enter:

- **Log entries** — the dates you mark as period days, flow levels (spotting, light, medium, heavy), symptoms and their values, free-text notes, and tags you create.
- **Correction history** — previous values of edited entries, with the time of each change, so you can review what changed and when. Past values are kept locally for this purpose.
- **Settings** — custom symptom names, your tag labels, the optional fertility view preference, reminder settings, and other preferences. All settings stay on the device and are included in your export.
- **Computed data** — cycle lengths, estimates, phases, insights, and (if you opt in) the ovulation estimate and fertile window. These are calculated locally from your log entries; they are not sent anywhere.

Moonpetal does not ask for your name, email address, phone number, precise location, contacts, photos, or any identity information. It does not collect device identifiers or advertising identifiers. It stores no health data off your device.

## How the app uses permissions

**Notifications (Android).** If you enable reminders, Moonpetal schedules local notifications on your device: a reminder before your estimated period and a configurable daily logging prompt. On Android 13 and later this uses the `POST_NOTIFICATIONS` permission, which you can grant or revoke in your device settings. Reminders are generated entirely on-device — they are not push messages and do not contact a server. The Linux build cannot deliver notifications and says so in the app. Haptic feedback for local reminders uses the `VIBRATE` permission.

**Choosing a backup file.** Export and restore use the system file picker. The app does not declare broad file-read or file-write permissions; you choose the location, and the app reads or writes only the file you pick.

**Internet permission.** The shipped release build declares no `INTERNET` permission. Debug and profile builds (used for development only, not distributed to users) include the `INTERNET` permission required by Flutter's development tooling; those builds do not send your log entries anywhere either. The About screen's "no network permission" statement refers to the release build you install from the store.

## What Moonpetal does not do

- No account, sign-in, or user profile.
- No cloud storage, backup, or sync between devices.
- No analytics, telemetry, or tracking SDKs.
- No advertising or advertising identifiers.
- No crash reporting code inside the app.
- No network calls and no automatic transmission of any kind.
- No sharing of your log entries, settings, notes, symptoms, or health information with third parties.

## Export and restore

The **Export & restore data** screen lets you save all log entries and Settings into one human-readable JSON text file, in a location you choose, and restore from that file when you need to. This is always an explicit action by you — the app never exports or uploads anything on its own.

Once you export a file, it is under your control. If you save it to a cloud drive, email it to yourself, or put it on another device, that service's own privacy policy applies to that copy; Moonpetal is not involved and does not receive it. A lost device without an exported backup means lost data.

## External links and Google Play

**Open-source link.** The About screen shows a link to the Moonpetal repository. Tapping it hands the URL to your device's browser or external opener; the app itself does not fetch it. The site you open has its own privacy policy.

**Google Play.** Moonpetal is distributed through the Google Play Store. As part of distributing the app, Google Play gives the developer a small amount of store-level information: generic install and uninstall counts, plus crash reports so app issues can be spotted and fixed. This is collected by Google Play, not by Moonpetal. It does not include your log entries, settings, notes, symptoms, or other health information. Moonpetal does not receive or use identifiable information from these metrics.

The Linux desktop build has no Google Play distribution layer.

## Data retention and deletion

Your data stays on your device until you change or delete it. There is no account to close and no server-side record to delete. Uninstalling the app removes the data it stores in its own app-private directory. Any backup file you exported and saved elsewhere is not affected; you can delete that file yourself.

## Changes to this policy

If Moonpetal's data practices change, this policy will be updated and the change will be reflected in a new app release. Because the app is open source, you can inspect the code behind these statements at any time.

## Questions

Moonpetal is open source. You can inspect the code or raise a question or concern through the project's repository: <https://github.com/DECSolutionsGroupLLC/Moonpetal>.
