#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Client: show a mimikry hint to the local civilian side player, at most once every 3 seconds.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Text <STRING>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_unit", "_text"];

if (_unit != call CBA_fnc_currentUnit || {side group _unit != civilian}) exitWith {};
if (CBA_missionTime - (missionNamespace getVariable [QGVAR(lastHint), -10]) < 3) exitWith {};
GVAR(lastHint) = CBA_missionTime;
[_text, 2] call ACEFUNC(common,displayTextStructured);
