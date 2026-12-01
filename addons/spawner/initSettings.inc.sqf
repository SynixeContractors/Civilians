private _category = [SETTINGS_CATEGORY, "6. Spawning"];

[QGVAR(maxCivs), "SLIDER", ["Max civilians", "Upper limit of ambient civilians alive at once."], _category, [0, 250, 60, 0], true] call CBA_fnc_addSetting;
[QGVAR(maxPerPlayer), "SLIDER", ["Max civilians around a player", "Upper limit of civilians within spawn range of one player."], _category, [0, 100, 25, 0], true] call CBA_fnc_addSetting;
[QGVAR(spawnMin), "SLIDER", ["Spawn distance min", "Civilians appear outdoors no closer than this (indoors they may be closer, out of sight)."], _category, [50, 1000, 200, 0], true] call CBA_fnc_addSetting;
[QGVAR(spawnMax), "SLIDER", ["Spawn distance max", ""], _category, [100, 2000, 650, 0], true] call CBA_fnc_addSetting;
[QGVAR(despawnDistance), "SLIDER", ["Despawn distance", "Civilians further than this from every player, and out of sight, are removed."], _category, [200, 3000, 950, 0], true] call CBA_fnc_addSetting;
[QGVAR(leaveDistance), "SLIDER", ["Leave distance", "Civilians who are leaving disappear once this far from players and out of sight."], _category, [100, 2000, 450, 0], true] call CBA_fnc_addSetting;
[QGVAR(perHome), "SLIDER", ["Residents per building", "Average residents spawned per residential building near players."], _category, [0, 2, 0.3, 2], true] call CBA_fnc_addSetting;
[QGVAR(spawnRate), "SLIDER", ["Spawn attempts per second", ""], _category, [0.2, 10, 2, 1], true, {}, true] call CBA_fnc_addSetting;
[QGVAR(minFps), "SLIDER", ["Minimum owner FPS", "Machines below this FPS get no new civilians."], _category, [5, 60, 25, 0], true] call CBA_fnc_addSetting;
[QGVAR(useHeadless), "CHECKBOX", ["Use headless clients", "Spawn civilians on headless clients when available."], _category, true, true] call CBA_fnc_addSetting;
[QGVAR(heightLimit), "SLIDER", ["Ignore players above (m)", "Players flying higher than this do not cause civilians to spawn."], _category, [10, 2000, 150, 0], true] call CBA_fnc_addSetting;
[QGVAR(speedLimit), "SLIDER", ["Ignore players faster than (km/h)", ""], _category, [10, 1000, 140, 0], true] call CBA_fnc_addSetting;
[QGVAR(dynamicSimulation), "CHECKBOX", ["Dynamic simulation", "Freeze civilians far from players (uses the mission's dynamic simulation distances)."], _category, true, true] call CBA_fnc_addSetting;
[QGVAR(companions), "CHECKBOX", ["Companions", "Some civilians walk around in pairs."], _category, true, true] call CBA_fnc_addSetting;
