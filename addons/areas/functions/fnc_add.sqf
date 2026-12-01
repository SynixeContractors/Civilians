#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Adds a civilian area. Can be called anywhere, the area is created on the server.
 *
 * Arguments:
 * 0: Area (trigger, marker, location, [center, radius] or area array) <ANY>
 * 1: Roles that live/work here, "Construction:2, Vendor" or [["Construction", 2]] (default: "") <STRING|ARRAY>
 * 2: Number of role civilians present (default: 6) <NUMBER>
 * 3: Normal population multiplier inside the area (default: 1) <NUMBER>
 * 4: Hostile chances [informant, insurgent], -1 uses the mission setting (default: [-1, -1]) <ARRAY>
 * 5: Area id to use, generated if empty (default: "") <STRING>
 *
 * Return Value:
 * Area id, "" when called on a client <STRING>
 *
 * Example:
 * [thisTrigger, "Construction:3, Vendor", 8, 0.5] call synixe_civs_areas_fnc_add
 *
 * Public: Yes
 */

params [
    ["_input", [], [objNull, "", locationNull, []]],
    ["_roles", "", ["", []]],
    ["_count", 6, [0]],
    ["_density", 1, [0]],
    ["_hostile", [-1, -1], [[]], 2],
    ["_id", "", [""]]
];

private _area = [_input] call FUNC(toArea);
if (_area isEqualTo []) exitWith {
    ERROR_1("Invalid civilian area: %1",_input);
    ""
};

if (!isServer) exitWith {
    [QGVAR(add), [_area, _roles, _count, _density, _hostile, _id]] call CBA_fnc_serverEvent;
    ""
};

if (_id == "") then {
    _id = format ["area_%1", GVAR(nextId)];
    GVAR(nextId) = GVAR(nextId) + 1;
};

private _roleList = [];
{
    private _role = [_x] call EFUNC(common,getRole);
    if (_role getOrDefault ["valid", false]) then {
        _roleList pushBack [_role get "name", _y];
    } else {
        WARNING_2("Civilian area %1: role %2 is not available, ignoring",_id,_x);
    };
} forEach ([_roles] call EFUNC(common,parseWeights));

// Replace an existing area with the same id
GVAR(list) = GVAR(list) select { (_x select AREA_ID) != _id };
GVAR(list) pushBack [_id, "population", _area, _roleList, _count max 0, _density max 0, _hostile];
publicVariable QGVAR(list);

INFO_4("Added civilian area %1 at %2: roles %3, base density %4",_id,_area select 0,_roleList,_density);
[QEVENT(areaAdded), [_id]] call CBA_fnc_globalEvent;
_id
