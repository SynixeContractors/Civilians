private _category = [SETTINGS_CATEGORY, "5. Behaviour"];

[QGVAR(budget), "SLIDER", ["Think budget (ms per frame)", "Time per frame the civilian brain may use on each machine that owns civilians."], _category, [0.1, 3, 0.5, 1], true] call CBA_fnc_addSetting;
[QGVAR(bravery), "SLIDER", ["Bravery", "Shifts how brave civilians are. Braver civilians panic later and calm down sooner."], _category, [-1, 1, 0, 2], true] call CBA_fnc_addSetting;
[QGVAR(fearHalfLife), "SLIDER", ["Fear half-life (seconds)", "How quickly fear fades once things calm down."], _category, [5, 300, 45, 0], true] call CBA_fnc_addSetting;
[QGVAR(panicThreshold), "SLIDER", ["Panic threshold", "Fear level at which civilians panic (wary at 40% of this)."], _category, [0.1, 1.5, 0.6, 2], true] call CBA_fnc_addSetting;
[QGVAR(contagion), "CHECKBOX", ["Panic spreads", "Panicking civilians frighten those around them."], _category, true, true] call CBA_fnc_addSetting;
[QGVAR(shelterLevel), "LIST", ["Shelter at heat level", "Civilians outside go indoors when their area reaches this level."], _category, [[1, 2, 3, 99], ["Tense", "Dangerous", "Warzone", "Never"], 1], true] call CBA_fnc_addSetting;
