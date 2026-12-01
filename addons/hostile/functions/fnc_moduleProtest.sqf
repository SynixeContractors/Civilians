#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Civilian Protest module.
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
if (!EGVAR(main,enabled)) exitWith { WARNING("Protest module used while Synixe Civilians is disabled") };

(_logic getVariable ["objectArea", [25, 25]]) params ["_a"];
[
    getPosATL _logic,
    _a,
    _logic getVariable ["Size", 15],
    _logic getVariable ["Intensity", 1],
    (_logic getVariable ["Duration", 30]) * 60,
    getDir _logic
] call FUNC(startProtest);
