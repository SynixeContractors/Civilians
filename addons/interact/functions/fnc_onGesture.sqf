#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Client: the player made a gesture. Stop / freeze halts civilians and drivers
 * facing the player, go lets them carry on.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Gesture <STRING>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_unit", "_gesture"];

if (!GVAR(gesturesEnabled) || {_gesture == ""} || {!isNull objectParent _unit}) exitWith {};
_gesture = toLower _gesture;

private _command = switch (true) do {
    case ("freeze" in _gesture || {"hold" in _gesture} || {"stop" in _gesture}): { "stop" };
    case ("gesturego" in _gesture || {"_go" in _gesture} || {"advance" in _gesture} || {"forward" in _gesture}): { "carryOn" };
    default { "" };
};
if (_command == "") exitWith {};
if (CBA_missionTime - (_unit getVariable [QGVAR(lastGesture), -5]) < 1.5) exitWith {};
_unit setVariable [QGVAR(lastGesture), CBA_missionTime];

private _targets = [];
{
    private _civ = if (_x isKindOf "CAManBase") then { _x } else { driver _x };
    if (!isNull _civ && {IS_CIV_TARGET(_civ)} && {alive _civ} && {[_unit, _civ, [60, 120] select (_civ != _x)] call FUNC(feelsAddressed)}) then {
        _targets pushBackUnique _civ;
    };
} forEach (_unit nearEntities [["CAManBase", "Car"], 120]);

{ [_x, _command, [-1]] call EFUNC(brain,command) } forEach _targets;
