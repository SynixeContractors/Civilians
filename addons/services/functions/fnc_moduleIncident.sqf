#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Emergency Call module.
 *
 * Arguments:
 * 0: Module <OBJECT>
 * 1: Synced units <ARRAY>
 * 2: Activated <BOOL>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params [["_logic", objNull, [objNull]], "", ["_activated", true, [true]]];

if (!isServer || {!_activated}) exitWith {};
[_logic getVariable ["Service", "police"], getPosATL _logic, true] call FUNC(request);
