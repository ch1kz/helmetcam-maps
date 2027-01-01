# Helmetcam maps

The Roblox Studio plugin for making maps for [Helmetcam](https://www.roblox.com/games/124079485347539).
Guide: [English](https://helmetcam.dev/guide.html), [Русский](https://helmetcam.dev/ru/guide.html),
[Español](https://helmetcam.dev/es/guide.html), [Português](https://helmetcam.dev/pt/guide.html),
[Indonesia](https://helmetcam.dev/id/guide.html). The same as plain text for an AI:
[guide.md](https://helmetcam.dev/guide.md)

## Install

Download `HelmetcamMaps.rbxm` from the [latest release](https://github.com/ch1kz/helmetcam-maps/releases/latest), put it in your plugins folder
(Studio: Plugins tab, Plugins Folder) and restart Studio.

## Build

Only if you change the code. With [Rojo](https://rojo.space):

    rojo build -o HelmetcamMaps.rbxm

To put it straight into your Studio:

    rojo build --plugin HelmetcamMaps.rbxm

## Files

| File | What it does |
|---|---|
| `src/Main.server.luau` | the toolbar button, the window and what its buttons do |
| `src/Panel.luau` | the window |
| `src/Place.luau` | every change to the open place |
| `src/Inspection.luau` | checks and packs a map |
| `src/Unions.luau` | takes unions apart |
| `src/MapServer.luau` | uploads |
| `src/Systems` | the map format, the same files the game runs |
| `src/MapTemplate.rbxm` | what "New map" inserts |
| `docs` | the site and the built plugin |

`src/Systems` is copied from the game. Changes there have to work on both sides, so open an issue first.

## License

MIT
