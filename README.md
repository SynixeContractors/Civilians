# Synixe Civilians

An ambient civilian population for Synixe Contractors missions. Civilians live in their homes, work and relax around the map, drive, park and react to what players do. Violence has lasting consequences.

Requires CBA, ACE and Synixe Factions. ZEN is optional: it adds Zeus modules and a context menu.

## Quick start

1. Enable **Synixe - Civilians > Main > Enabled** in the mission's CBA settings (off by default).
2. Optionally set the **Nation**. Leave it empty to use the terrain default; terrains with none fall back to Altian.
3. Play. The whole terrain is populated around players, using map data where it exists and automatic detection elsewhere.

Everything else is optional tuning. All settings live under **Synixe - Civilians**: main, areas, map data, population and heat, behaviour, spawning, vehicles, interaction, hostile civilians, emergency services and debug.

## What civilians do

- **Roles** (`CfgCivRoles`): Resident, Pedestrian, Business, Construction, Farmer, Fisherman, Beachgoer, Vendor, Worshipper (plus Driver, Protester and Responder, which are used internally).
  - Each role has unit types (Synixe Factions `Citizen_*`, resolved for the nation and climate) and working hours.
  - Each also has a weighted list of activities.
- **Activities**: home, wander, visit (cafe, shop, square, bench, church), chat, sit, work, beach (including swimming), fish, leave, accompany, curious, drive, ride, protest, respond.
  - Weather and time of day change what they pick: in rain and at night more stay home, fewer wander, sit or chat, and the beach empties (`weightRain` / `weightNight` per activity in `CfgCivActivities`).
- **Reactions** interrupt activities by priority: captive, surrender, panic, report (informants), shelter, get down, stop, sent away, avoid, wary.
- **Fear** builds up from shots nearby, bullets passing (Suppressed), explosions, being hit and seeing someone die. Panic spreads to people nearby.
  - Frightened civilians hide indoors, drop flat, or flee and hide.
  - Drivers speed away or bail out.
- **Heat**: violence heats up a 200 m grid. Tense areas empty out, dangerous areas send people indoors, and emergency services avoid warzones.
  - Heat fades over time.
  - Civilian deaths permanently reduce an area's population (recovery is optional).
- **Vehicles**:
  - Parked cars persist per spot for the whole mission.
  - Through-traffic drives past players. Some drivers park and get out; some residents take their car and leave.
  - Drivers low on fuel stop at the nearest gas station, fill up and carry on (**Gas stations** setting).
  - Speed limits apply in this order: speed zones, then towns, then a global limit.
  - Taking a civilian car within sight of civilians is reported as theft.
- **Players can**:
  - Use ACE actions on civilians (stop, carry on, go home, leave the area, calm down, question) and on vehicles (stop, carry on, back up, everyone out).
  - Use stop/go gestures, honk the horn, or scare civilians with low-flying helicopters.
  - Hold civilians at gunpoint: they put their hands up (ACE surrender) or run.
- **Hostile civilians** (all off by default):
  - Informants spot players, walk off and make a phone call. If nobody stops them in time, enemy groups nearby learn the players' position.
  - Hidden insurgents carry spare magazines and attack nearby players when they get a chance.
  - Protests gather crowds that gesture, throw things at higher intensity, and break up under fire.
- **Emergency services**: EMS, Fire and Police respond to casualties, wrecks, theft, unrest and protests.
  - They come from station points or from a road out of sight.
  - They never enter danger zones or areas that are too hot.

## Map data

Each terrain can ship hand-made points in `addons/maps/CfgCivMaps.hpp`.

**Point types:** home, work, construction, farm, fish, beach, eat, shop, meet, relax, worship, protest, park, speed limit zone, danger zone, EMS/Fire/Police stations, point of interest, no civilians.

Missions can add or replace points with their own `class CfgCivMaps` in `description.ext`. Set `replace = 1` to ignore the mod's data.

**Fallbacks:**
- Point types that a terrain's data doesn't include are detected automatically from terrain objects and surfaces. The **Automatic detection** setting controls this.
- Homes always fall back to every suitable building.
- Parking falls back to road-side spots near houses.
- Speed limits fall back to town and global limits.

### Editing a terrain

1. Open any mission on the terrain in Eden (`hemtt launch mapping` opens Stratis).
2. **Tools > Civilian Map Data > Import this terrain's map data** loads what exists.
3. **Auto-generate points around camera** (or for the whole terrain) places detected points as a starting draft. Generated points go in the Eden layer "Civilian points (auto-generated)", so you can hide or lock them, and "Delete auto-generated points" removes only that layer's points.
4. Place, move, resize and delete point modules from **Systems > Modules > Synixe Civilians - Map Data**.
   - Area points (beach, construction site, farm, speed zone...) use the module's area.
   - Module direction matters for parking, fishing, beaches (facing the water) and protests.
   - Each type has its own options: **People** for spots, **Max people** for areas (-1 works it out from the size), **Speed limit** for speed zones, **Facing** for parking spaces. Homes, stations and zones have none.
   - A parking space's rectangle is the space itself. Only cars that fit are parked there, and a car is never spawned where it would clip into a building, wall, tree or another vehicle.
5. **Validate points** selects mistakes: points in water, homes without a building, duplicates, points inside a No Civilians area.
6. **Export map data to clipboard**. The text is a complete data file for the terrain.
7. Save it as a text file and embed it in the mod:
   ```bash
   python3 tools/embed_map_data.py path/to/export.txt
   ```
   This writes `addons/maps/data/<World>.hpp` and includes it in `CfgCivMaps.hpp`. Commit both.

**Updating existing data:** open the terrain in Eden, then **Tools > Civilian Map Data > Load embedded map data** to get the points back as modules. Edit them, export again and re-run the script. To load an export without the mod, copy it and use **Load map data from clipboard**.

Loading replaces the map points in the mission (undo with Ctrl+Z). Export with auto-generated drafts removed, or they will be embedded too.

Point modules placed in a normal mission add those points for that mission only.

**Icons:** module icons are drawn as SVG in `tools/icons/`. Run `tools/build_icons.sh` (needs `rsvg-convert` and HEMTT) to rebuild `addons/maps/ui/icon_<name>_ca.paa`.

## Mission modules (Eden)

| Module | Purpose |
|---|---|
| Civilian Area | Roles that live or work here (`Construction:3, Vendor`), how many, normal population multiplier, own informant/insurgent chances (sliders, off uses the mission settings). Sync triggers or use the module area. Synced editor-placed civilians join the ambient population. |
| Civilian Exclusion Zone | No civilians spawn or walk here. |
| Civilian Protest | Starts a protest when activated (size, intensity peaceful/angry/violent, duration, direction it faces). |
| Emergency Call | Calls police, EMS or fire when activated. |
| Map point modules | See Map data. |

## Zeus (ZEN)

Modules under **Synixe Civilians**:
- Civilian Area, Exclusion / Danger Zone, Remove Nearest Area
- Spawn Civilians
- Point of Interest (civilians come and look)
- Map Point (any type, including stations, parking and speed zones)
- Start / Stop Protest, Call Emergency Service
- Set Heat, Panic Civilians, Activate Insurgents
- Toggle Civilian Spawning

The context menu on civilians offers: stop, carry on, go home, leave, calm down, panic, surrender, make informant, take up arms, release.

The debug overlay draws areas, points, heat and civilians on the Zeus map (setting **Debug > Zeus overlay**).

## API

All functions can be called from anywhere unless noted.

```sqf
// Areas
[thisTrigger, "Construction:3, Vendor", 8, 0.5] call synixe_civs_areas_fnc_add;      // returns id
["base_marker"] call synixe_civs_areas_fnc_addExclusion;
[[getPos _x, 300], "", "danger"] call synixe_civs_areas_fnc_addExclusion;          // emergency services stay out
["area_0"] call synixe_civs_areas_fnc_remove;

// Map points (Global = every machine, JIP safe)
["interest", getPosATL _wreck, 0, [20, 20, 0, false], 10] call synixe_civs_maps_fnc_addPointGlobal;
["speed", getPosATL _x, 0, [300, 300, 0, false], 20] call synixe_civs_maps_fnc_addPointGlobal;
[_id] call synixe_civs_maps_fnc_removePointGlobal;

// Population
[getPos _x, 25] call synixe_civs_population_fnc_addHeat;
[getMarkerPos "town", 0, 500] call synixe_civs_population_fnc_setHeat;
[getPos player] call synixe_civs_population_fnc_getLevel;                          // 0-3, anywhere

// Spawning (server side state)
[getPosATL player, "Construction", 4, 20] call synixe_civs_spawner_fnc_spawn;
[false] call synixe_civs_spawner_fnc_setEnabled;
[{ params ["_slot"]; !((_slot get "pos") inArea "vip_zone") }] call synixe_civs_spawner_fnc_addSpawnFilter; // server
["Pedestrian"] call synixe_civs_spawner_fnc_getCivs;                               // server

// Individual civilians
[this, "Construction"] call synixe_civs_brain_fnc_adopt;                           // editor placed unit joins
[_civ, "goHome"] call synixe_civs_brain_fnc_command;  // stop, carryOn, goHome, leave, calm, forget
[_civ, "panic", [getPosATL _shooter]] call synixe_civs_brain_fnc_react;
[_civ, 0.7, getPosATL _shooter] call synixe_civs_brain_fnc_addFear;
[_civ, "leave"] call synixe_civs_brain_fnc_doActivity;
["dance", { params ["_state", "_mode"]; ... }] call synixe_civs_brain_fnc_registerActivity; // every machine

// Hostile
[getMarkerPos "embassy", 30, 25, 2] call synixe_civs_hostile_fnc_startProtest;
[getMarkerPos "ambush", 200, 0.2] call synixe_civs_hostile_fnc_activateInsurgents;
[_civ] call synixe_civs_hostile_fnc_activateInsurgent;

// Services
["police", getPosATL _car] call synixe_civs_services_fnc_request;
```

Set `_civ setVariable ["synixe_civs_persistent", true]` to keep a civilian from being despawned.

Public unit variables: `synixe_civs_managed`, `synixe_civs_role`, `synixe_civs_status`.

## CBA events

Global events, unless marked local (raised on the machine that owns the civilian, usually a headless client).

| Event | Arguments |
|---|---|
| `synixe_civs_civSpawned` | unit, role |
| `synixe_civs_civDespawned` (server local) | unit, role |
| `synixe_civs_civKilled` | unit, killer, instigator, position |
| `synixe_civs_civPanicked` | unit, threat position |
| `synixe_civs_civSurrendered` | unit, player |
| `synixe_civs_civQuestioned` | unit, player, flags |
| `synixe_civs_civForgotten` | unit |
| `synixe_civs_civAdopted` / `civRemoved` (local) | unit, role |
| `synixe_civs_activityStarted` (local) | unit, activity |
| `synixe_civs_reactionStarted` / `reactionEnded` (local) | unit, reaction |
| `synixe_civs_heatLevelChanged` | cell, old level, new level, position |
| `synixe_civs_areaAdded` / `areaRemoved` | id |
| `synixe_civs_pointAdded` / `pointRemoved` (local) | id, type |
| `synixe_civs_interestAdded` | id, position |
| `synixe_civs_spawningToggled` | enabled |
| `synixe_civs_vehicleStolen` | vehicle, thief, witness |
| `synixe_civs_parkedCarSpawned` | vehicle |
| `synixe_civs_trafficSpawned` | vehicle, driver |
| `synixe_civs_informantReported` | informant, target, position |
| `synixe_civs_insurgentActivated` | unit |
| `synixe_civs_protestStarted` | id, position, intensity |
| `synixe_civs_protestEnded` / `protestDispersed` | id, position |
| `synixe_civs_responseRequested` | service, position, id |
| `synixe_civs_responseDispatched` | service, start, position, id |
| `synixe_civs_responseArrived` | service, vehicle, position |
| `synixe_civs_responseEnded` | service, vehicle |
| `synixe_civs_vendorTrade` (local, the player's machine) | vendor, player |

## Extending

- **Roles, nations, animation sets, activities, reactions, point types, building keywords, services**: config classes `CfgCivRoles`, `CfgCivNations`, `CfgCivAnims`, `CfgCivActivities`, `CfgCivReactions`, `CfgCivPointTypes`, `CfgCivBuildings`, `CfgCivServices`.
- **Missions** can override `CfgCivMaps` and `CfgCivServices` in `description.ext`.
- **Trading**: vendors get a **Trade** action once `synixe_civs_vendorTradeEnabled` is `true` on the player's machine. It raises `synixe_civs_vendorTrade` locally, for a shop (such as Crate) to open its own interface.
- **Animations** are checked against `CfgMovesMaleSdr` when the game loads. Missing ones are skipped with a warning in the RPT.

## Development

```bash
hemtt check            # lint
hemtt launch civs      # test mission on Stratis, debug overlay on, Zeus for logged in admin
hemtt launch mapping   # empty Stratis mission for editing map data
```

Components (`addons/`):

| Component | Purpose |
|---|---|
| main | Macros and main settings |
| common | Roles, nations, animations, utilities |
| areas | Civilian areas and exclusion/danger zones |
| maps | Map points, detection and the Eden tool |
| population | Heat and casualties |
| spawner | Server director, headless client owners |
| brain | Per-frame scheduler, reactions, fear |
| activities | Daily life |
| vehicles | Parking, traffic, speed limits, theft |
| interact | Player interaction |
| hostile | Informants, insurgents, protests |
| services | EMS, Fire, Police |
| zeus | ZEN modules |
| debug | Overlay and stats |

Civilians run on headless clients when available, otherwise on the server. Each one is alone in its own group (companions are separate civilians that follow).
