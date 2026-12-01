[
    QGVAR(nightFactor),
    "SLIDER",
    ["Night population", "How many outdoor civilians remain at night, relative to the day."],
    [SETTINGS_CATEGORY, "1. Main"],
    [0, 1, 0.25, 2],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(rainFactor),
    "SLIDER",
    ["Rain sensitivity", "How strongly rain keeps outdoor civilians inside (0 = ignore rain)."],
    [SETTINGS_CATEGORY, "1. Main"],
    [0, 1, 0.6, 2],
    true
] call CBA_fnc_addSetting;
