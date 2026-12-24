# LIANUS Stream Deck

Native iPadOS app prototype for the Elgato Stream Deck Mini using Elgato's official [Stream Deck Kit for iPad](https://github.com/elgatosf/streamdeck-kit-ipad).

## Current prototype
- Six-key Mini layout with dark navy / cyan LIANUS styling.
- Microphone mute state toggle (app UI / device key state only; it does not yet mute the RØDE/Focusrite audio path).
- Hue and Scenes folder navigation prototypes.
- iPad dashboard showing connection status and stream timer display.

## Important limitations
This is an early prototype. Twitch chat, viewer count, Philips Hue control, scene switching, and actual microphone/audio muting require integrations with those services and/or the streaming software. A Stream Deck key can only control those systems when a supported control path is connected.

The Elgato SDK requires Stream Deck Connect and the iPadOS **Communicates with Drivers** entitlement. Building a simulator app does not grant that entitlement or prove that a signed app can be installed on a physical iPad.

## Build
The Xcode project is generated from `project.yml` using XcodeGen. See GitHub Actions for the simulator build check.
