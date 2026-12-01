#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Map point module, runs on every machine and adds the point for this mission.
 *
 * Arguments:
 * 0: Module <OBJECT>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params [["_logic", objNull, [objNull]]];

if (isNull _logic || {is3DEN}) exitWith {};

private _type = getText (configOf _logic >> QGVAR(type));
private _area = [];
if (getNumber (configOf _logic >> "canSetArea") > 0) then {
    (_logic getVariable ["objectArea", []]) params [["_a", 0], ["_b", 0], ["_angle", getDir _logic], ["_rect", false]];
    _area = [_a, _b, _angle, _rect];
};

[_type, getPosATL _logic, getDir _logic, _area, _logic getVariable ["Capacity", -1], "module"] call FUNC(addPoint);
GVAR(curatedTypes) set [toLower _type, true];
