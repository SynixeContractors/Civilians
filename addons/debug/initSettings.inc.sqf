private _category = [SETTINGS_CATEGORY, "11. Debug"];

[QGVAR(map), "CHECKBOX", ["Map overlay", "Draw civilians, areas, points and heat on the map."], _category, false, false] call CBA_fnc_addSetting;
[QGVAR(zeus), "CHECKBOX", ["Zeus overlay", "Draw areas, points, heat and civilians on the Zeus map."], _category, true, false] call CBA_fnc_addSetting;
[QGVAR(points), "CHECKBOX", ["Show map points", "Include map points in the overlay (when zoomed in)."], _category, true, false] call CBA_fnc_addSetting;
[QGVAR(text), "CHECKBOX", ["Zeus debug text", "Shows what civilians near Zeus are doing above their heads. Synced to every machine, so it costs network traffic: use it while testing."], _category, false, true] call CBA_fnc_addSetting;
[QGVAR(textRange), "SLIDER", ["Debug text range", "Civilians this close to Zeus show their text."], _category, [10, 300, 80, 0], false] call CBA_fnc_addSetting;
