private _category = [SETTINGS_CATEGORY, "8. Interaction"];

[QGVAR(gunpointEnabled), "CHECKBOX", ["Gunpoint", "Civilians react to weapons aimed at them: hands up, or run."], _category, true, true, {}, true] call CBA_fnc_addSetting;
[QGVAR(gesturesEnabled), "CHECKBOX", ["Gestures", "Civilians and drivers stop for stop/freeze gestures and carry on with go."], _category, true, true] call CBA_fnc_addSetting;
[QGVAR(hornEnabled), "CHECKBOX", ["Horn", "Pedestrians step aside when honked at."], _category, true, true] call CBA_fnc_addSetting;
[QGVAR(flyScareEnabled), "CHECKBOX", ["Low flying", "Civilians scatter from low helicopters."], _category, true, true, {}, true] call CBA_fnc_addSetting;
[QGVAR(questioning), "CHECKBOX", ["Questioning", "ACE action to question civilians. Informants and insurgents tend to be nervous."], _category, true, true] call CBA_fnc_addSetting;
[QGVAR(mimikry), "CHECKBOX", ["Civilian player hints", "Players on the civilian side get hints about what AI civilians would react to."], _category, false, true, {}, true] call CBA_fnc_addSetting;
