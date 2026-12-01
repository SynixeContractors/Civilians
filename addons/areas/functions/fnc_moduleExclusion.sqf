#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Civilian Exclusion Zone module.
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

private _triggers = (synchronizedObjects _logic) select { _x isKindOf "EmptyDetector" };
{
    [_x] call FUNC(addExclusion);
} forEach ([[_logic], _triggers] select (_triggers isNotEqualTo []));
