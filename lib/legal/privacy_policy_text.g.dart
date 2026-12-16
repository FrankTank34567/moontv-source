// GENERATED from store/privacy.md by tool/store/sync_privacy.py.
// Do not edit: edit store/privacy.md and run the script.

/// The privacy policy, word for word as published (store/privacy.md).
const String kPrivacyPolicyMarkdown = r'''
# Moon TV privacy policy

Last updated: 30 November 2026

Moon TV is a player for a privately run media server. It shows what that server provides: live TV, recordings, films and series. It has no ads, no tracking and no analytics, and no account with the developer.

## Who the app talks to

Moon TV talks to the server you sign in to. Your sign-in, what you watch and the settings saved with your account go to that server and to no one else.

On your home network, the app looks for servers to sign in to and for screens to play on. That stays on your network.

A few optional features fetch public pictures, lists or videos straight from the sites that publish them: trailers from YouTube, artwork and suggestions from The Movie Database, book covers from Open Library, free audiobooks from LibriVox and the Internet Archive, and theme files from GitHub. If you switch on skipping sponsor messages in trailers, the list of where to skip comes from SponsorBlock. Those sites see your device's internet address, as any website would. Moon TV asks them only for what it needs, and tells them nothing about you or your account.

Voice search, when you use it, turns your words into text with Apple's speech recognition. On Apple TV this happens on the device; on iPhone and iPad Apple may do it on its own servers. Moon TV does not record or keep the audio.

In the demo, the films play from public hosts: the Blender Foundation's own site, and the public test streams of Mux and THEOplayer. The demo signs in to nothing and sends nothing anywhere else.

## Emergency alerts and notifications

Moon TV can show emergency alerts, such as weather warnings, that the server you sign in to passes on. So that an alert can reach the device when the app is not open, the app asks Apple's notification service for an address for this device and gives it to that server, with the alert choices you made on this device. The server keeps this by device, not with your account, and uses it only to send alerts through Apple. You can turn alerts off in Settings, Emergency alerts, and the server forgets the device when you sign out.

## Location

Moon TV asks for this device's location only if you allow it, and only while you are using the app. It is used for one thing: showing emergency alerts for where the device is. The app takes an approximate position, rounds it to about a kilometer, and sends that rounded point only to the server you sign in to. The server keeps it with the device's alert settings, not with your account. If you say no, alerts follow the server's own place, or a place you choose in Settings.

Moon TV never sends a more exact position than that, and uses the device's location for nothing else. Places for Channel Watch are typed in, not taken from the device.

Location is never used for advertising and never sent to anyone but the server you sign in to.

## Diagnostic reports

If the app crashes, it saves a report on the device and sends it to the server you sign in to the next time it connects. You can turn this off in Settings, About, Diagnostics & Logging. A report of what the app was doing is sent only when you choose "Send report to server" there, and only to that same server. Reports go only to that server.

## The server you sign in to

The server you sign in to holds the accounts, watch history and settings that the app needs to work. It is run by you or by the person who gave you the account, and what it keeps stays on it: Moon TV sends your user name, what you watch and its crash reports only to that server, and sends none of it to the app's developer or to anyone else. That server keeps your user name and the account's number, so it knows who is signed in; what you watch and how far you got, so it can resume where you left off and show what is next; and crash and fault reports from the app, so faults can be fixed. These are kept with your account. If you use emergency alerts, it also keeps the device's notification address and its rounded location, so the right alerts reach it; those are kept by device, not linked to your account.

All of this is used only to make Moon TV work. None of it is used for advertising, not sold, not shared with anyone else, and not used to track you across other apps or websites. To have an account and what it holds removed, ask the person who gave you the account, or write to the support address.

Ask whoever runs your server what it keeps.

## On your device

Settings, sign-in details, saved pictures and downloads stay on the device. Deleting the app removes them.

## Children

Moon TV is not directed at children. Accounts are made by the person who runs the server, and the app keeps nothing beyond what is listed above for anyone, children included.

## Changes and questions

If this policy changes, the new version is posted here with a new date. For questions, use the contact on the Moon TV support page: https://franktank34567.github.io/moontv-support/support.html
''';
