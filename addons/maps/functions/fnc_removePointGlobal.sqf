#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Removes a map point on every machine.
 *
 * Arguments:
 * 0: Point id <STRING>
 *
 * Return Value:
 * None
 *
 * Public: Yes
 */

params [["_id", "", [""]]];

[QGVAR(jip_) + _id] call CBA_fnc_removeGlobalEventJIP;
[QGVAR(removePoint), [_id]] call CBA_fnc_globalEvent;
