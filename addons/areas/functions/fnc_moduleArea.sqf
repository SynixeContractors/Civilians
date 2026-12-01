#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Civilian Area module.
 *
 * Arguments:
 * 0: Module <OBJECT>
 * 1: Synced units <ARRAY>
 * 2: Activated <BOOL>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params [["_logic", objNull, [objNull]], "", ["_activated", true, [true]]];

if (!isServer || {!_activated}) exitWith {};

private _roles = _logic getVariable ["Roles", ""];
private _count = _logic getVariable ["Count", 6];
private _density = _logic getVariable ["Density", 1];
// -1 falls back to the mission settings
private _hostile = if (_logic getVariable ["Hostile", false]) then {
    [_logic getVariable ["Informants", 0.1], _logic getVariable ["Insurgents", 0.05]]
} else {
    [-1, -1]
};

private _synced = synchronizedObjects _logic;
private _triggers = _synced select { _x isKindOf "EmptyDetector" };
private _sources = [[_logic], _triggers] select (_triggers isNotEqualTo []);

private _ids = _sources apply {
    [_x, _roles, _count, _density, _hostile] call FUNC(add)
};

// Editor placed civilians synced to the module join the ambient population
private _roleWeights = [_roles] call EFUNC(common,parseWeights);
private _defaultRole = if (count _roleWeights > 0) then { (keys _roleWeights) select 0 } else { "Resident" };
private _area = [_sources select 0] call FUNC(toArea);
{
    if (_x isKindOf "CAManBase" && {alive _x}) then {
        [QEGVAR(brain,adopt), [_x, _defaultRole, ["area", _area, _ids select 0]], _x] call CBA_fnc_targetEvent;
    };
} forEach _synced;
