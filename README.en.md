# DCS Santa Claus AI by Yaja

This Mod adds Santa's sleigh, pulled by nine reindeer, to DCS World missions as an AI aircraft. Players cannot fly it. It works on its own and needs no other Mod.

**Tested with DCS: `2.9.34.31370`**

日本語: [README.md](README.md)

## Files it adds

| Location (from `Saved Games\DCS\`) | Contents |
|---|---|
| `Mods\aircraft\Santa Claus\` | Aircraft definition, exterior model, lights, liveries, menu pictures and presents. |

This folder is the only thing it adds. The DCS installation, your controls and your scripts are not changed.

## Install

1. Close DCS.
2. If `Mods\aircraft\` already contains a `Santa Claus` folder, move it out of `Mods` first. This Mod cannot be used together with another Santa Mod that has the same aircraft ID.
3. Extract the ZIP and copy its `Mods` folder into the profile you use, usually `Saved Games\DCS`. Do not delete your existing `Mods` folder.
4. Check that `Saved Games\DCS\Mods\aircraft\Santa Claus\entry.lua` exists, then start DCS.

To update, remove the old `Santa Claus` folder and install again in the same way. To uninstall, close DCS and remove only the `Santa Claus` folder.

## Place it in a mission

1. Add an aircraft in the Mission Editor and choose the type `Santa Claus`.
2. Choose an AI level such as `Excellent` for `Skill`. `Player` and `Client` cannot be used.
3. For an air start, set the first waypoint to `Turning Point`.
4. Add the waypoints it should fly to.

- **Air refuelling**: it can take fuel from boom tankers. The receptacle is at Santa's mouth.
- **Presents**: choose them on the payload page.

## Known limits

- On a moving carrier, the reindeer may keep running while the sleigh stands still.
- AI has not succeeded in dropping presents.
- Multiplayer has not been tested.

## License

[MIT License](LICENSE). You may change and redistribute this Mod as long as you keep the copyright notice and the license text. It comes without any warranty.
