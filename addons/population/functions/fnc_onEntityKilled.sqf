#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Server EntityKilled handler: heat, casualties and the civKilled event.
 *
 * Arguments:
 * 0: Killed <OBJECT>
 * 1: Killer <OBJECT>
 * 2: Instigator <OBJECT>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_unit", "_killer", "_instigator"];

if !(_unit isKindOf "CAManBase") exitWith {};

private _pos = getPosATL _unit;
if (isNull _instigator) then { _instigator = _unit getVariable ["ace_medical_lastDamageSource", _killer] };
if (isNull _instigator) then { _instigator = _killer };

if (IS_MANAGED(_unit)) then {
    [_pos, GVAR(heatCivKilled), 1, 1] call FUNC(addHeat);
    private _side = str side group _instigator;
    if (!isNull _instigator && {_instigator != _unit}) then {
        GVAR(sideKills) set [_side, (GVAR(sideKills) getOrDefault [_side, 0]) + 1];
    };
    [QEVENT(civKilled), [_unit, _killer, _instigator, _pos]] call CBA_fnc_globalEvent;
} else {
    [_pos, GVAR(heatKilled), 1] call FUNC(addHeat);
};
