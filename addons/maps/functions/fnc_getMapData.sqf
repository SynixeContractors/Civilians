#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the configured point list for the current terrain (mission data first).
 *
 * Arguments:
 * None
 *
 * Return Value:
 * [[type, x, y, z, dir, a, b, angle, rect, capacity], ...] <ARRAY>
 *
 * Public: No
 */

private _mission = missionConfigFile >> "CfgCivMaps" >> worldName;
private _data = [];
if (isClass _mission && {getNumber (_mission >> "replace") > 0}) exitWith {
    getArray (_mission >> "points")
};
if (missionNamespace getVariable [QGVAR(useMapData), true]) then {
    _data append getArray (configFile >> "CfgCivMaps" >> worldName >> "points");
};
_data append getArray (_mission >> "points");
_data
