#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Client: honking the horn makes pedestrians ahead step aside.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Weapon <STRING>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_unit", "_weapon"];

if (!GVAR(hornEnabled) || {!("horn" in toLower _weapon)}) exitWith {};
private _vehicle = objectParent _unit;
if (isNull _vehicle || {driver _vehicle != _unit}) exitWith {};
if (CBA_missionTime - (_unit getVariable [QGVAR(lastHorn), -5]) < 1) exitWith {};
_unit setVariable [QGVAR(lastHorn), CBA_missionTime];

private _velocity = velocity _vehicle;
private _heading = if (vectorMagnitude _velocity > 1) then { (_velocity select 0) atan2 (_velocity select 1) } else { getDir _vehicle };
private _reach = 20 + (speed _vehicle) * 0.6;
{
    if (IS_CIV_TARGET(_x) && {alive _x} && {isNull objectParent _x}) then {
        private _rel = abs ((((_vehicle getDir _x) - _heading) + 540) % 360 - 180);
        if (_rel < 25 || {(_x distance2D _vehicle) < 8}) then {
            [_x, "avoid", [getPosATL _vehicle, _velocity]] call EFUNC(brain,react);
        };
    };
} forEach (_vehicle nearEntities ["CAManBase", _reach]);
