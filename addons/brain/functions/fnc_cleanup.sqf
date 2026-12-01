#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Removes a civilian that died, was deleted or changed locality from this machine's brain.
 *
 * Arguments:
 * 0: Id <NUMBER>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_id"];

private _state = GVAR(states) deleteAt _id;
private _idx = GVAR(civs) findIf { (_x select 1) == _id };
if (_idx != -1) then {
    GVAR(civs) deleteAt _idx;
    if (GVAR(index) >= _idx) then { GVAR(index) = (GVAR(index) - 1) max 0 };
};
if (isNil "_state") exitWith {};

private _unit = _state get "unit";
// Activities and reactions release their claims in "end"
if ((_state get "reaction") != "") then { [_state, false] call FUNC(endReaction) };
if ((_state get "activity") != "") then { [_state] call FUNC(endActivity) };

if (!isNull _unit) then {
    { _unit removeEventHandler _x } forEach (_state get "ehs");
    _unit setVariable [QGVAR(id), nil];
};
[QEVENT(civRemoved), [_unit, _state get "roleName"]] call CBA_fnc_localEvent;
