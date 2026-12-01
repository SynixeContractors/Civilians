[
    QGVAR(useMapData),
    "CHECKBOX",
    ["Use terrain map data", "Use the hand made points shipped with the mod for this terrain (homes, beaches, construction sites, parking...)."],
    [SETTINGS_CATEGORY, "3. Map Data"],
    true,
    true,
    {},
    true
] call CBA_fnc_addSetting;

[
    QGVAR(autoDetect),
    "LIST",
    ["Automatic detection", "Detect points from terrain objects where the map data has none."],
    [SETTINGS_CATEGORY, "3. Map Data"],
    [[0, 1, 2], ["Off", "Fill types missing from map data", "Always, merged with map data"], 1],
    true,
    {},
    true
] call CBA_fnc_addSetting;

[
    QGVAR(disabledTypes),
    "EDITBOX",
    ["Disabled point types", "Point types to ignore in this mission, e.g. 'beach, construction'."],
    [SETTINGS_CATEGORY, "3. Map Data"],
    "",
    true,
    {},
    true
] call CBA_fnc_addSetting;
