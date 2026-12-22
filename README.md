# Helmetcam maps

The Roblox Studio plugin for making maps for [Helmetcam](https://www.roblox.com/games/124079485347539).
[How to make a map](https://ch1kz.github.io/helmetcam-maps/guide.html)

## Build

With [Rojo](https://rojo.space):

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
| `docs` | the site |

`src/Systems` is copied from the game. Changes there have to work on both sides, so open an issue first.

## License

MIT
