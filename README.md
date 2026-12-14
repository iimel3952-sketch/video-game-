# TRUCK LIFE USA

Open-world American pickup truck simulator — Roblox game + Expo Go game app, same game, same trucks, same Texas world.

![Truck](https://iimel3952-sketch.github.io/Palmy-YouTube-Videos/assets/truck-photo.jpg)

## The game
Buy Ford/GMC/Chevy/Ram-style pickups, build engines, design wheels and tires, lift or lower suspension, build custom beds, paint with a color wheel, customize exhaust, manufacture trailers, haul goosenecks, save builds, store trucks in a mega garage, work jobs, join convoys and truck meets, race, pull, off-road and show your truck across Texas — Stockyards, Downtown Fort Worth, Speedway, ranches, mud parks and drag strip.

## Roblox game (this repo)
Luau + Rojo. `rojo serve`, connect Studio plugin, Play, publish under Ji's Roblox account. See docs/PUBLISH.md.

## Game app
Expo Go app in its own repo: Truck-Life-USA-App. Same dealership, garage, jobs and modes on phone.

## Systems
- Dealership: 12 vehicles, prices, HP/torque
- Engine builder: diesel/gas, turbo, ECU, performance affects speed
- Wheel & tire designer: sizes affect truck
- Suspension/lift, custom bed lengths, paint colors/finishes, 11 exhausts, 11 trailer types
- Jobs & economy, money saving with DataStore
- 20 game modes, day/night + weather cycle
- Texas map builder areas + highways
- Driving HUD: speed, menus mobile/PC/console friendly

## Folders
src/server — server systems. src/client — UI/HUD. src/shared — vehicles/customization/modes/jobs data. app/ — Expo copy. docs/ — publish + roadmap.

## Status
Playable foundation code. Detailed 3D models/interiors and trailer physics are next phases in Studio. Not yet published inside Roblox — publishing needs Ji's account.

## License
See LICENSE.md. Copyright Palmy Flask Studio.

## Creator
Roblox profile: https://www.roblox.com/share?code=8fc37677c8439f40be219ba1e71b284e&type=Profile&source=ProfileShare&stamp=1797272558198

## Multiplayer

Multiplayer systems: `src/server/Multiplayer.server.lua` (server) and `src/client/MultiplayerUI.client.lua` (client UI) — play together in convoys, truck meets and shared jobs.

