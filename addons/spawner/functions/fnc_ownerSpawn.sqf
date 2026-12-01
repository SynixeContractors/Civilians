#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Owner side: spawns a requested civilian (and companion) and hands them to the brain.
 *
 * Arguments:
 * Request data, see synixe_civs_spawner_fnc_request <ARRAY>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_id", "_roleName", "_pos", "_dir", "_anchor", "_home", "_flags", "_companion", "_areaId", ["_activity", ""]];

private _unit = [_roleName, _pos, _dir] call FUNC(createCiv);
if (isNull _unit) exitWith {};

private _state = [_unit, _roleName, _anchor, _flags, _home] call EFUNC(brain,adopt);
if (_activity != "") then { _state set ["forcedActivity", _activity] };
// Spawned inside: start at home rather than walking off immediately
if (!isNull _home && {_activity == ""}) then { _state set ["forcedActivity", "home"] };

private _units = [_unit];
if (_companion) then {
    private _other = [_roleName, _pos getPos [1.5, random 360], _dir] call FUNC(createCiv);
    if (!isNull _other) then {
        private _otherState = [_other, _roleName, _anchor, [], _home] call EFUNC(brain,adopt);
        _otherState set ["companion", _unit];
        _otherState set ["forcedActivity", "accompany"];
        _units pushBack _other;
    };
};

[QGVAR(spawned), [_units, _id, _roleName, _anchor, _home, _areaId, _flags]] call CBA_fnc_serverEvent;
