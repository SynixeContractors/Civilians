#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Makes a civilian vehicle reverse a short distance, then wait. Can be called anywhere.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Seconds to reverse (default: 5) <NUMBER>
 *
 * Return Value:
 * None
 *
 * Public: Yes
 */

params [["_vehicle", objNull, [objNull]], ["_time", 5, [0]]];

if (!local _vehicle) exitWith {
    [QGVAR(backUp), _this, _vehicle] call CBA_fnc_targetEvent;
};

private _driver = driver _vehicle;
if (isNull _driver || {!IS_MANAGED(_driver)}) exitWith {};

[_driver, "stop", [120]] call EFUNC(brain,react);
_vehicle limitSpeed -1;

// AI cannot be reliably told to reverse, so push the vehicle back gently
[{
    params ["_args", "_handle"];
    _args params ["_vehicle", "_end"];
    if (isNull _vehicle || {!alive _vehicle} || {CBA_missionTime > _end} || {!isTouchingGround _vehicle}) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
    };
    private _velocity = velocityModelSpace _vehicle;
    _vehicle setVelocityModelSpace [0, -3.5, _velocity select 2];
}, 0, [_vehicle, CBA_missionTime + _time]] call CBA_fnc_addPerFrameHandler;
