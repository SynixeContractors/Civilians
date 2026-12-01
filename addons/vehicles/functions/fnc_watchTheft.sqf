#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Client: watches for civilians who see a player take a civilian vehicle, for 20 seconds.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Thief <OBJECT>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_vehicle", "_thief"];

[{
    params ["_args", "_handle"];
    _args params ["_vehicle", "_thief", "_end"];
    if (isNull _vehicle || {CBA_missionTime > _end} || {_vehicle getVariable [QPVAR(stolen), false]}) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
    };
    private _eye = (getPosASL _vehicle) vectorAdd [0, 0, 1];
    private _witnesses = (_vehicle nearEntities ["CAManBase", 150]) select {
        alive _x && {IS_MANAGED(_x)} && {!(_x getVariable ["ACE_isUnconscious", false])}
        && {(_x distance _vehicle) < 15 || {([_x, "VIEW", _vehicle] checkVisibility [eyePos _x, _eye]) > 0.3}}
    };
    if (_witnesses isEqualTo []) exitWith {};

    [_handle] call CBA_fnc_removePerFrameHandler;
    private _witness = _witnesses select 0;
    _vehicle setVariable [QPVAR(stolen), true, true];
    [getPosATL _vehicle, 3, 0] call EFUNC(population,addHeat);
    { [_x, 0.4, getPosATL _vehicle] call EFUNC(brain,addFear) } forEach (_witnesses select [0, 5]);
    [QEVENT(vehicleStolen), [_vehicle, _thief, _witness]] call CBA_fnc_globalEvent;
}, 2, [_vehicle, _thief, CBA_missionTime + 20]] call CBA_fnc_addPerFrameHandler;
