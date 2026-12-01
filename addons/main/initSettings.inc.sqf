[
    QGVAR(enabled),
    "CHECKBOX",
    ["Enabled", "Master switch for the ambient civilian population. Requires a mission restart."],
    [SETTINGS_CATEGORY, "1. Main"],
    false,
    true,
    {},
    true
] call CBA_fnc_addSetting;

// Nations from Synixe Factions identities that have civilians and a CfgCivNations entry
private _nations = [["", "Terrain default"]];
{
    private _id = configName _x;
    if (
        isClass (configFile >> "CfgCivNations" >> _id)
        && {isClass (configFile >> "CfgVehicles" >> format ["synixe_factions_civilians_Citizen_Polo_Pants_%1", _id])}
    ) then {
        _nations pushBack [_id, getText (_x >> "displayName")];
    };
} forEach ("true" configClasses (configFile >> "SynixeIdentities"));

[
    QGVAR(nation),
    "LIST",
    ["Nation", "Civilian nation (Synixe Factions identity). Terrain default uses the terrain's nation, falling back to Altian."],
    [SETTINGS_CATEGORY, "1. Main"],
    [_nations apply {_x select 0}, _nations apply {_x select 1}, 0],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(density),
    "SLIDER",
    ["Population density", "Multiplier on how many civilians live in the world."],
    [SETTINGS_CATEGORY, "1. Main"],
    [0, 4, 1, 2],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(roleDensity),
    "EDITBOX",
    ["Role multipliers", "Per role density multipliers, e.g. 'Beachgoer:0, Construction:2'. Roles not listed use 1."],
    [SETTINGS_CATEGORY, "1. Main"],
    "",
    true
] call CBA_fnc_addSetting;
