#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Client: a player got into a vehicle. Civilian vehicles become touched (never
 * despawned) and taking the driver seat may be witnessed as theft.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Role <STRING>
 * 2: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_unit", "_role", "_vehicle"];

if !(_vehicle getVariable [QPVAR(civVehicle), false]) exitWith {};
[QGVAR(touched), [_vehicle]] call CBA_fnc_serverEvent;

if (_role != "driver" || {_vehicle getVariable [QPVAR(stolen), false]}) exitWith {};
[_vehicle, _unit] call FUNC(watchTheft);
