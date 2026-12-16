# GVS LAN server

Minecraft Java Edition 26.1.2 server for GVS LAN. It is made for one LAN evening with about 30 players, and it takes up to 40. There is no tournament and no schedule. Everyone plays what they want. Everything players see in the game is in Norwegian.

This repo has the documentation and the settings of the server. The ready server folder with Java, Paper, plugins and maps is not here, see [What is not in this repo](#what-is-not-in-this-repo).

## How the server works

Players spawn in the lobby. Every game mode has its own hole in the ground. You jump into a hole and you are in the queue. The game starts when enough players are in.

| Mode | Players | Arenas |
| --- | --- | --- |
| BedWars solo | from 3 | 2 arenas with 6 places |
| BedWars duo | from 4 | 1 arena with 12 places |
| BedWars trio | from 6 | 2 arenas with 18 places |
| SkyWars solo | from 4 | 2 arenas |
| SkyWars duo | from 6 | 1 arena |
| SkyWars trio | from 9 | 1 arena |
| Murder Mystery | 6 to 16 | 2 maps, Offices and Santa Factory |
| Duels 1v1 | 2 | you pick a kit after the jump |

Duels have two kinds of combat. Normal combat (1.9+) has the kits Sverd, Øks, Bue, Pot, Stridsklubbe, Spyd, Sumo and UHC. Old combat (1.8) has Sverd, Bue, Pot, Sumo and UHC. Old combat is only in the duels, and all other modes use normal combat. You can also challenge one player with `/duel <name>`.

To go back to the lobby, type `/bw leave`, `/sw quit` or `/mm leave`. `/queue leave` takes you out of the duel queue.

The lobby also has a parkour. Stand on the plate on the emerald block north in the lobby, to the right of the duels. The finish is on the island behind the GVS LAN sign. If you fall, you start again from the last checkpoint.

Holograms in the lobby show top lists for wins and broken beds in BedWars, wins and kills in SkyWars and Murder Mystery, duel wins and the best parkour times.

## Joining as a player

1. Start Minecraft Java Edition 26.1.2. Other versions can't join.
2. In Multiplayer, click Add Server and type the address that the server window shows.
3. The first time, a window opens where you make a password of at least 5 characters. After that you type the same password every time you join.

The server runs in offline mode, so it does not check Minecraft accounts. That is also why everyone has a default skin. The AuthMe passwords protect the names instead.

## Running the server

1. Copy the whole ready folder to the server PC, for example to `C:\GVS_LAN`. Use a path without æ, ø and å, or Java may not start.
2. Right click `OPEN_FIREWALL.bat` and choose Run as administrator. It opens port 25565 TCP for the game and 24454 UDP for voice chat. You only do this once.
3. Start `START_LAN.bat` and wait until `Done` shows up in the window. The first start takes 1 to 3 minutes. The window also shows the address for the players. If Windows asks about network access for Java, allow both network types.
4. Stop the server with `stop` in the same window, not with the X.

Java is already in the `runtime` folder, so nothing has to be installed. The server does not need internet.

### Memory

`START_LAN.bat` picks the memory from the RAM in the PC. It takes 12 GB if the PC has 30 GB or more, 6 GB from 15 GB, and 3 GB below that. To set your own number, add this line after the `setlocal` line in `START_LAN.bat`:

```bat
set "GVS_HEAP=8G"
```

Don't change `-XX:+UseG1GC`. G1 is the name of the garbage collector in Java, not an amount of memory. With `UseG12GC` Java stops right away with `Unrecognized VM option`.

## Playing over the internet

`START_PLAYIT.bat` starts the same server together with the playit.gg plugin.

1. Start `START_PLAYIT.bat` instead of `START_LAN.bat`.
2. The window shows a link `https://playit.gg/claim/...`. Open it in the browser, log in to playit.gg and confirm. This is only needed once.
3. The address for your friends is on playit.gg. Players on the local network still join with the local address.

Until the claim is done, every player without OP gets `Check server logs to get playit.gg claim link to setup tunnel` in the chat every 3 seconds. It stops after the claim.

Everyone who knows the address can join. To let in only your own people, type `whitelist add NAME` for each player and then `whitelist on`.

## Admin

Before the evening, join the server with your name and register. Then type this in the server window:

```
lp user NAME parent add admin
```

Register the admin names early. A name belongs to the first person who registers it.

These commands are typed in the server window:

| Command | What it does |
| --- | --- |
| `authme password NAME NEW_PASSWORD` | new password for a player who forgot it |
| `authme unregister NAME` | deletes the registration, the player makes a new one |
| `kick NAME`, `ban NAME`, `pardon NAME` | kick, ban, let back in |
| `whitelist add NAME`, `whitelist on`, `whitelist off` | only listed players can join |
| `list` | who is online |
| `stop` | stop the server |

## Voice chat

Players who want to talk need the Simple Voice Chat 2.6.27 mod for 26.1.2. Without the mod you play as normal. Voice chat over playit.gg is not tested.

## Plugins

| Plugin | Version | Used for |
| --- | --- | --- |
| Paper | 26.1.2 | the server itself |
| AuthMe | 6.0.1 | passwords |
| LuckPerms | 5.5.95 | groups and permissions |
| EssentialsX, EssentialsXSpawn | 2.22.0 | spawn and basic commands |
| Multiverse-Core | 5.8.2 | the worlds |
| WorldEdit | 7.4.6 | needed by WorldGuard |
| WorldGuard | 7.0.18 | protects the lobby and the arenas |
| AdvancedPortals | 2.8.1 | the holes in the lobby |
| ScreamingBedWars | 0.2.44 | BedWars |
| MythicSkywars | 5.6.40 nightly 39, fixed copy | SkyWars |
| Murder Mystery (Plugily) | 2.0.9, fixed copy | Murder Mystery |
| Duels (Optimised) | 8.4 | duels and kits |
| OldCombatMechanics | 2.8.1 | old combat in the duels |
| Parkour | 7.2.6 | the parkour in the lobby |
| FancyHolograms | 2.12.0 | the holograms in the lobby |
| ajLeaderboards | 2.11.0 | top lists |
| PlaceholderAPI | 2.12.3 | placeholders for the top lists |
| TAB | 6.2.1 | the player list |
| GrimAC | 2.3.74 | anticheat |
| Simple Voice Chat | 2.6.27 | voice chat |
| playit.gg | 1.1.2 | internet play, only with `START_PLAYIT.bat` |

Two plugin jars in the ready folder are fixed for 26.1.2: `MythicSkywars-5.6.40-nightly.39-gvs.jar` and `murdermystery-2.0.9-gvs.jar`. Don't replace them with the normal downloads. The official Murder Mystery 2.1.10 is on spigotmc.org, but it is not tested with this server.

## What is in this repo

The `server` folder has the same layout as the ready folder:

- `server.properties`, `bukkit.yml`, `spigot.yml` and the Paper configs in `config`
- the configs of all plugins in `plugins`, with arenas, kits, portals, holograms, top lists, WorldGuard regions and the Norwegian messages
- `lobby/datapacks/gvs`, a small datapack that resets the duel arenas after a fight and removes duplicate Murder Mystery labels
- `START_LAN.bat`, `START_PLAYIT.bat`, `OPEN_FIREWALL.bat` and the short Norwegian guide `README.txt`

## What is not in this repo

Java, `paper.jar`, the plugin jars, the worlds and all player data are not here. The Minecraft EULA does not allow sharing the server jar, and the plugins have their own licenses. The whole folder is also over 600 MB.

## When something does not work

If a player can't join, check that the player is on the same network and has version 26.1.2. Also check that `OPEN_FIREWALL.bat` was run as administrator.

Red lines about api, sessionserver or update in the server window mean that the server has no internet. The game is not affected.

If Java stops with `Unrecognized VM option`, someone changed the Java flags in `START_LAN.bat`. Copy the file from the ready folder again.
