#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * The nearest gas station a vehicle can drive to, within the refuel range.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * Position of the pump, or [] when there is none <ARRAY>
 *
 * Public: No
 */

params ["_vehicle"];

private _stations = nearestTerrainObjects [getPosATL _vehicle, ["FUELSTATION"], GVAR(refuelRange), true, true];
private _index = _stations findIf { [_vehicle, getPosATL _x] call FUNC(isReachableByRoad) };
if (_index == -1) exitWith { [] };
getPosATL (_stations select _index)
