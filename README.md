# LIANUS Stream Deck

Eine eigene iPadOS-App für das **Elgato Stream Deck Mini**, aufgebaut mit Elgatos offiziellem StreamDeckKit.

## Zieloberfläche

- Mikrofon stummschalten
- Twitch-Chat öffnen
- Hue-Steuerung
- Zuschaueranzeige
- Stream-Timer
- Szenen-/Ordnerseiten: Startet gleich, Gameplay, BRB und Stream-Ende

## Wichtige technische Grenze

Eine normale Website kann das physische Stream Deck Mini auf iPadOS nicht direkt steuern. Dafür ist eine native iPadOS-App nötig, die Elgatos StreamDeckKit und die Stream Deck Connect-Treiberintegration verwendet.

## Status

Dieses Repository ist die Projektbasis. Der nächste Schritt ist die native App mit Elgatos SDK und der erforderlichen iPadOS-Treiberberechtigung. Ein erfolgreicher Simulator-Build allein beweist noch nicht, dass die App auf einem echten iPad installiert und mit dem Stream Deck verbunden werden kann.

## Voraussetzungen

- iPadOS 16 oder neuer
- Stream Deck Connect mit aktiviertem Stream Deck Device Driver
- Xcode 15 oder neuer für den iOS-Simulator-/App-Build
- Elgato StreamDeckKit: https://github.com/elgatosf/streamdeck-kit-ipad

## Quellen

- [Elgato Stream Deck Kit für iPad](https://github.com/elgatosf/streamdeck-kit-ipad)
- [Elgato iPad-Dokumentation](https://docs.elgato.com/ipad/)
