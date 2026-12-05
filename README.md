# AnotherPBOR
Code for my WIP Roblox game "Another Pokemon Battle or RPG" (title not final). I started this project in 2025 and continued it on-and-off until 2026. I have included the scripts here so that people may reuse them and read them. The RBXM file is the best way to export this.

This code is for others to use and share. As the project is on hiatus and unfinished, I have not written a full documentation for it (sorry, but there are greener pastures, and Roblox is a dying platform...).

The architecture is as follows:
- Server scripts are all under a script called Main in ServerScriptService. This script simply require()s its children.
- Client scripts are all under a script called ClientMain in StarterPlayerScripts. This script simply requrie()s its children.
- Stylization is in ReplicatedStorage and is simply used for data storage about the Pokemon.

# Server
It contains these scripts:
- DataStore is an implementation of ProfileStore (https://github.com/MadStudioRoblox/ProfileStore). It handles data, but also remotes.
- MonStats lists the stats of every playable Pokemon.
- MorphSpawning takes care of spawning in and evolving.
- SpawnpointHandler takes care of spawning, which will allow you to spawn in the lobby, on the main map, or in an obby.
- StickersAndItemsAndKillbricks takes care of Touched events for stickers, items, and also killbricks in the obbies. (If you are wondering why all of these are in one script, then I didn't do it.)
- MoveMaster indexes all the move scripts, and also handles cooldowns. Within it are all the move scripts.
# Client
It contains these scripts:
- GUIMaster handles all menus, which means spawning, using moves, going to obbies, receiving notifications, etc.
- ZonesAndChunks is my own work, which implements ZonePlus (https://1foreverhd.github.io/ZonePlus/) to make a system that allows for areas with custom music, ambience, and atmospheres.
- MusicMaster is a playlist handler, which gives me a modular way to control the music.
