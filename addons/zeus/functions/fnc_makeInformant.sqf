#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Turns a civilian into an informant. Runs where the civilian is local.
 *
 * Arguments:
 * 0: Civilian <OBJECT>
 *
 * Return Value:
 * None
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]]];

if (!local _unit) exitWith { [QGVAR(makeInformant), [_unit], _unit] call CBA_fnc_targetEvent };
private _state = [_unit] call EFUNC(brain,getState);
if (_state isEqualTo createHashMap) exitWith {};
(_state get "flags") set ["informant", true];
_unit setVariable [QPVAR(informant), true, true];
