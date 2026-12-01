private _category = [SETTINGS_CATEGORY, "4. Population & Heat"];

[QGVAR(halfLife), "SLIDER", ["Heat half-life (minutes)", "How quickly an area calms down after violence."], _category, [1, 120, 15, 0], true] call CBA_fnc_addSetting;
[QGVAR(heatImpact), "SLIDER", ["Heat impact on population", "How much heat empties an area. At 1, a warzone keeps 10% of its civilians outside."], _category, [0, 1, 1, 2], true] call CBA_fnc_addSetting;
[QGVAR(casualtyImpact), "SLIDER", ["Casualty impact", "Population lost in an area per civilian killed there (0.1 = 10%)."], _category, [0, 0.5, 0.1, 2], true] call CBA_fnc_addSetting;
[QGVAR(casualtyRecovery), "SLIDER", ["Casualty recovery (minutes)", "Time for one casualty's effect to wear off. 0 = never during the mission."], _category, [0, 600, 0, 0], true] call CBA_fnc_addSetting;
[QGVAR(levelTense), "SLIDER", ["Tense at heat", "Civilians are nervous, fewer are outside."], _category, [1, 100, 20, 0], true] call CBA_fnc_addSetting;
[QGVAR(levelDangerous), "SLIDER", ["Dangerous at heat", "Civilians shelter indoors."], _category, [1, 100, 50, 0], true] call CBA_fnc_addSetting;
[QGVAR(levelWarzone), "SLIDER", ["Warzone at heat", "Civilians flee or hide, emergency services stay away."], _category, [1, 200, 80, 0], true] call CBA_fnc_addSetting;
[QGVAR(heatCivKilled), "SLIDER", ["Heat: civilian killed", ""], _category, [0, 100, 30, 0], true] call CBA_fnc_addSetting;
[QGVAR(heatKilled), "SLIDER", ["Heat: anyone else killed", ""], _category, [0, 100, 8, 0], true] call CBA_fnc_addSetting;
[QGVAR(heatGunfire), "SLIDER", ["Heat: gunfire near civilians", "Per throttled report (at most one per cell every 5 seconds)."], _category, [0, 20, 2, 1], true] call CBA_fnc_addSetting;
[QGVAR(heatExplosion), "SLIDER", ["Heat: explosion near civilians", ""], _category, [0, 50, 6, 0], true] call CBA_fnc_addSetting;
