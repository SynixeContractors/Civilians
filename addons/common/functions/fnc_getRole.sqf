#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the resolved definition of a role for the current nation and climate.
 * The returned HashMap is cached and shared, do not modify it.
 *
 * Arguments:
 * 0: Role name (case insensitive) <STRING>
 *
 * Return Value:
 * Role <HASHMAP> (empty if the role does not exist)
 *
 * Example:
 * ["Construction"] call synixe_civs_common_fnc_getRole
 *
 * Public: Yes
 */

params [["_name", "", [""]]];

private _key = toLower _name;
private _cached = GVAR(roleCache) get _key;
if (!isNil "_cached") exitWith { _cached };

private _cfg = configFile >> "CfgCivRoles" >> _name;
if (!isClass _cfg || {getNumber (_cfg >> "scope") == 0}) exitWith {
    WARNING_1("Unknown role '%1'",_name);
    GVAR(roleCache) set [_key, createHashMap];
    createHashMap
};

private _nation = call FUNC(getNation);
private _climate = call FUNC(getClimate);
private _nationCfg = configFile >> "CfgCivNations" >> _nation >> "Roles" >> configName _cfg;

// Nation overrides role, climate specific overrides generic
private _fnc_entry = {
    params ["_entry", ["_climateVariant", false]];
    private _paths = [];
    if (_climateVariant) then { _paths pushBack (_nationCfg >> (_entry + _climate)) };
    _paths pushBack (_nationCfg >> _entry);
    if (_climateVariant) then { _paths pushBack (_cfg >> (_entry + _climate)) };
    _paths pushBack (_cfg >> _entry);
    private _idx = _paths findIf { !isNull _x && {isArray _x || isNumber _x || isText _x} };
    if (_idx == -1) then { configNull } else { _paths select _idx };
};

private _fnc_pairs = {
    params ["_array"];
    private _names = [];
    private _weights = [];
    for "_i" from 0 to (count _array - 1) step 2 do {
        _names pushBack (_array select _i);
        _weights pushBack (_array param [_i + 1, 1]);
    };
    [_names, _weights]
};

// Units
(([getArray (["units", true] call _fnc_entry)] call _fnc_pairs)) params ["_types", "_typeWeights"];
private _classes = [];
private _classWeights = [];
{
    private _class = if (isClass (configFile >> "CfgVehicles" >> _x)) then {
        _x
    } else {
        format ["synixe_factions_civilians_%1_%2", _x, _nation]
    };
    if (isClass (configFile >> "CfgVehicles" >> _class)) then {
        _classes pushBack _class;
        _classWeights pushBack (_typeWeights select _forEachIndex);
    } else {
        WARNING_3("Role %1: unit type %2 does not exist for nation %3",_name,_x,_nation);
    };
} forEach _types;

(([getArray (["activities"] call _fnc_entry)] call _fnc_pairs)) params ["_activities", "_activityWeights"];

private _multipliers = [missionNamespace getVariable [QEGVAR(main,roleDensity), ""]] call FUNC(parseWeights);

private _maxPerPoint = getNumber (["maxPerPoint"] call _fnc_entry);
if (_maxPerPoint <= 0) then { _maxPerPoint = 999 };

private _role = createHashMapFromArray [
    ["name", configName _cfg],
    ["key", _key],
    ["displayName", getText (["displayName"] call _fnc_entry)],
    ["classes", _classes],
    ["classWeights", _classWeights],
    ["activities", _activities apply {toLower _x}],
    ["activityWeights", _activityWeights],
    ["hours", getArray (["hours"] call _fnc_entry)],
    ["spawnAt", toLower getText (["spawnAt"] call _fnc_entry)],
    ["pointTypes", getArray (["pointTypes"] call _fnc_entry) apply {toLower _x}],
    ["urban", getNumber (["urban"] call _fnc_entry)],
    ["density", getNumber (["density"] call _fnc_entry) * (_multipliers getOrDefault [_key, 1])],
    ["outdoor", getNumber (["outdoor"] call _fnc_entry) > 0],
    ["maxRain", getNumber (["maxRain"] call _fnc_entry)],
    ["bravery", getArray (["bravery"] call _fnc_entry)],
    ["companionChance", getNumber (["companionChance"] call _fnc_entry)],
    ["maxPerPoint", _maxPerPoint],
    ["driveChance", getNumber (["driveChance"] call _fnc_entry)],
    ["valid", _classes isNotEqualTo []]
];

if (_classes isEqualTo []) then {
    INFO_3("Role %1 has no units for nation %2 / climate %3, it will not spawn",_name,_nation,_climate);
};

GVAR(roleCache) set [_key, _role];
_role
