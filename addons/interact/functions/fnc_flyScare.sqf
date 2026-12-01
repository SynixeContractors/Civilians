#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Client: civilians under a low flying helicopter flown by the player scatter.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _player = call CBA_fnc_currentUnit;
private _vehicle = objectParent _player;
if (isNull _vehicle || {!(_vehicle isKindOf "Helicopter")} || {driver _vehicle != _player} || {!isEngineOn _vehicle}) exitWith {};

private _height = (getPosATL _vehicle) select 2;
if (_height > 60) exitWith {};

private _velocity = velocity _vehicle;
private _center = (getPosATL _vehicle) vectorAdd (_velocity vectorMultiply 1.5);
_center set [2, 0];
private _radius = 15 + (60 - _height) * 0.8;
{
    if (IS_MANAGED(_x) && {alive _x} && {isNull objectParent _x} && {CBA_missionTime - (_x getVariable [QGVAR(lastScare), -10]) > 5}) then {
        _x setVariable [QGVAR(lastScare), CBA_missionTime];
        [_x, "avoid", [getPosATL _vehicle, _velocity]] call EFUNC(brain,react);
        [_x, linearConversion [0, 60, _height, 0.35, 0.05, true], getPosATL _vehicle] call EFUNC(brain,addFear);
    };
} forEach (_center nearEntities ["CAManBase", _radius]);
