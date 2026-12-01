private _category = [SETTINGS_CATEGORY, "7. Vehicles"];

[QGVAR(types), "EDITBOX", ["Vehicle types", "Synixe Factions civilian vehicle types (resolved for the nation) or class names, with weights."], _category, "Hatchback:4, Hatchback_Sport:1, SUV:2, Offroad:3, Offroad_Covered:1, Jeep:1, Van_Transport:2, Van_Cargo:1, Jay_Box:1, Jay_Flatbed:1", true, {}, true] call CBA_fnc_addSetting;
[QGVAR(parked), "CHECKBOX", ["Parked cars", "Cars parked at parking spots and along streets near homes. Each spot remembers its car for the whole mission."], _category, true, true, {}, true] call CBA_fnc_addSetting;
[QGVAR(parkedChance), "SLIDER", ["Parking spot occupancy", "Chance a parking spot has a car."], _category, [0, 1, 0.55, 2], true] call CBA_fnc_addSetting;
[QGVAR(parkedLocked), "SLIDER", ["Locked cars", "Chance a parked car is locked."], _category, [0, 1, 0.4, 2], true] call CBA_fnc_addSetting;
[QGVAR(maxParked), "SLIDER", ["Max parked cars", ""], _category, [0, 200, 50, 0], true] call CBA_fnc_addSetting;
[QGVAR(parkedDistance), "SLIDER", ["Parked car distance", "Parked cars exist within this distance of players."], _category, [100, 1500, 550, 0], true] call CBA_fnc_addSetting;
[QGVAR(traffic), "CHECKBOX", ["Traffic", "Civilians drive past players and to parking spots."], _category, true, true, {}, true] call CBA_fnc_addSetting;
[QGVAR(maxTraffic), "SLIDER", ["Max traffic vehicles", ""], _category, [0, 60, 10, 0], true] call CBA_fnc_addSetting;
[QGVAR(maxTrafficPerPlayer), "SLIDER", ["Max traffic around a player", ""], _category, [0, 20, 4, 0], true] call CBA_fnc_addSetting;
[QGVAR(trafficDistance), "SLIDER", ["Traffic spawn distance", "Traffic appears this far from players (out of sight)."], _category, [300, 3000, 1100, 0], true] call CBA_fnc_addSetting;
[QGVAR(trafficTracks), "CHECKBOX", ["Traffic on dirt tracks", ""], _category, false, true] call CBA_fnc_addSetting;
[QGVAR(globalSpeedLimit), "SLIDER", ["Speed limit (km/h)", "Outside towns, unless a speed limit zone applies."], _category, [10, 200, 70, 0], true] call CBA_fnc_addSetting;
[QGVAR(townSpeedLimit), "SLIDER", ["Town speed limit (km/h)", ""], _category, [5, 150, 35, 0], true] call CBA_fnc_addSetting;
[QGVAR(refuel), "CHECKBOX", ["Gas stations", "Drivers low on fuel stop at the nearest gas station and fill up."], _category, true, true] call CBA_fnc_addSetting;
[QGVAR(refuelBelow), "SLIDER", ["Refuel below", "Drivers look for a gas station when their fuel is below this."], _category, [0.05, 0.5, 0.2, 2], true] call CBA_fnc_addSetting;
[QGVAR(refuelRange), "SLIDER", ["Gas station range", "How far drivers go out of their way for a gas station."], _category, [500, 5000, 2000, 0], true] call CBA_fnc_addSetting;
[QGVAR(theft), "CHECKBOX", ["Vehicle theft", "Civilians notice players taking civilian vehicles (raises synixe_civs_vehicleStolen)."], _category, true, true, {}, true] call CBA_fnc_addSetting;
