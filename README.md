# Helmetcam maps

The Roblox Studio plugin for making maps for [Helmetcam](https://www.roblox.com/games/124079485347539).
[How to make a map](https://helmetcam.dev/guide.html)

## Install

Download [HelmetcamMaps.rbxm](https://helmetcam.dev/HelmetcamMaps.rbxm), put it in your plugins folder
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
