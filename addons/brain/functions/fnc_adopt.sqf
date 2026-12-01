#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Puts a unit under control of the civilian brain. Works for spawned and editor
 * placed units, call it where the unit is local (or use the
 * "synixe_civs_brain_adopt" target event).
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Role (default: "Resident") <STRING>
 * 2: Anchor: ["home", building] / ["point", id] / ["area", area, areaId] / ["pos", pos] (default: ["pos", position]) <ARRAY>
 * 3: Flags, e.g. informant, insurgent (default: empty) <HASHMAP|ARRAY>
 * 4: Home building (default: objNull) <OBJECT>
 *
 * Return Value:
 * State <HASHMAP>
 *
 * Example:
 * [this, "Construction"] call synixe_civs_brain_fnc_adopt
 *
 * Public: Yes
 */

params [
    ["_unit", objNull, [objNull]],
    ["_roleName", "Resident", [""]],
    ["_anchor", [], [[]]],
    ["_flags", createHashMap, [createHashMap, []]],
    ["_home", objNull, [objNull]]
];

if (isNull _unit || {!alive _unit}) exitWith { createHashMap };
if (!local _unit) exitWith {
    [QGVAR(adopt), _this, _unit] call CBA_fnc_targetEvent;
    createHashMap
};

private _existing = [_unit] call FUNC(getState);
if (_existing isNotEqualTo createHashMap) exitWith { _existing };

private _role = [_roleName] call EFUNC(common,getRole);
if !(_role getOrDefault ["valid", false]) then {
    _role = ["Resident"] call EFUNC(common,getRole);
};
if (_flags isEqualType []) then { _flags = createHashMapFromArray _flags };
if (_anchor isEqualTo []) then { _anchor = ["pos", getPosATL _unit] };

call FUNC(start);
[_unit] call FUNC(setupUnit);

(_role get "bravery") params [["_bMin", 0.05], ["_bMid", 0.35], ["_bMax", 0.9]];
private _bravery = ((random [_bMin, _bMid, _bMax]) + EGVAR(brain,bravery) * 0.5) max 0 min 1;

private _id = GVAR(nextId);
GVAR(nextId) = _id + 1;

private _state = createHashMapFromArray [
    ["id", _id],
    ["unit", _unit],
    ["role", _role],
    ["roleName", _role get "name"],
    ["anchor", _anchor],
    ["home", _home],
    ["flags", _flags],
    ["bravery", _bravery],
    ["runSpeed", random [3.5, 5, 6.5]],
    ["hourOffset", random [-0.75, 0, 0.75]],
    ["fear", 0],
    ["fearTime", CBA_missionTime],
    ["threatPos", []],
    ["activity", ""],
    ["actData", createHashMap],
    ["lastActivity", ""],
    ["reaction", ""],
    ["reactData", createHashMap],
    ["reactPrio", -1],
    ["status", ""],
    ["next", CBA_missionTime + random 2],
    ["ehs", []]
];

_unit setVariable [QGVAR(id), _id];
_unit setVariable [VAR_MANAGED, true, true];
_unit setVariable [VAR_ROLE, _role get "name", true];
if (count _flags > 0) then { _unit setVariable [VAR_FLAGS, keys _flags] };
_unit setVariable [QPVAR(informant), _flags getOrDefault ["informant", false], true];
_unit setVariable [QPVAR(insurgent), _flags getOrDefault ["insurgent", false], true];

private _ehs = _state get "ehs";
_ehs pushBack ["FiredNear", _unit addEventHandler ["FiredNear", {
    params ["_unit", "_firer", "_distance", "_weapon"];
    if (_firer == _unit || {_weapon in ["Throw", "Put"]} || {"horn" in toLower _weapon}) exitWith {};
    private _amount = linearConversion [0, 70, _distance, 0.45, 0.08, true];
    if ((_firer weaponAccessories currentMuzzle _firer) select 0 != "") then { _amount = _amount * 0.4 };
    [_unit, _amount, getPosATL _firer, "gunfire"] call FUNC(addFear);
}]];
_ehs pushBack ["Suppressed", _unit addEventHandler ["Suppressed", {
    params ["_unit", "_distance", "_shooter"];
    [_unit, linearConversion [0, 10, _distance, 0.6, 0.25, true], getPosATL _shooter, "gunfire"] call FUNC(addFear);
}]];
_ehs pushBack ["Explosion", _unit addEventHandler ["Explosion", {
    params ["_unit", "", "_source"];
    private _pos = [getPosATL _unit, getPosATL _source] select !isNull _source;
    [_unit, 0.9, _pos, "explosion"] call FUNC(addFear);
}]];
_ehs pushBack ["Hit", _unit addEventHandler ["Hit", {
    params ["_unit", "_source"];
    private _pos = [getPosATL _unit, getPosATL _source] select !isNull _source;
    [_unit, 1.2, _pos, "hit"] call FUNC(addFear);
}]];

GVAR(civs) pushBack [_unit, _id];
GVAR(states) set [_id, _state];

[QEVENT(civAdopted), [_unit, _role get "name"]] call CBA_fnc_localEvent;
_state
