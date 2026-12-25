# LIANUS Stream Deck

A customizable, iPad-friendly web control dashboard with a dark navy / cyan LIANUS look.

## Web app features
- 3 × 2 virtual Stream Deck layout with folders and multiple pages.
- Edit button names, emoji/icons, colors, and actions.
- Local toggle buttons, URL buttons, folder navigation, message actions, and timer.
- Reorder keys, delete keys, add keys, and restore the default layout.
- Export/import a JSON backup.
- Responsive layout designed for iPad split-screen.
- PWA manifest and service worker for adding to the iPad Home Screen and basic offline use.

## Open / install
Deploy this repository as a static website over HTTPS. On iPad, open the deployed URL in Safari, tap Share, then **Add to Home Screen**.

## Important hardware limitations
This is a web app. It controls its own virtual buttons and timer only. A normal browser website cannot directly program or trigger the physical keys of an Elgato Stream Deck Mini, mute the RØDE/Focusrite audio path, control OBS scenes, fetch live Twitch viewer counts, or operate Philips Hue without additional integrations and permissions. The existing native iPad SDK prototype remains separate.

## Native iPad app prototype
See [Elgato Stream Deck Kit for iPad](https://github.com/elgatosf/streamdeck-kit-ipad). A simulator build does not prove that a signed app can be installed on a physical iPad.
