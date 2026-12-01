#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Server: destroyed buildings call the fire service.
 *
 * Arguments:
 * 0: Previous object <OBJECT>
 * 1: New object <OBJECT>
 * 2: Is ruin <BOOL>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_from", "_to", "_isRuin"];

if (_isRuin) then { ["fire", getPosATL _to] call FUNC(request) };
