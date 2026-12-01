#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the building above a unit or position, objNull if under the open sky.
 *
 * Arguments:
 * 0: Unit or position ASL <OBJECT|ARRAY>
 *
 * Return Value:
 * Building <OBJECT>
 *
 * Public: Yes
 */

params [["_target", objNull, [objNull, []]]];

private _pos = _target;
private _ignore = objNull;
if (_target isEqualType objNull) then {
    _pos = getPosASL _target;
    _ignore = _target;
};

private _hit = lineIntersectsSurfaces [_pos vectorAdd [0, 0, 0.5], _pos vectorAdd [0, 0, 30], _ignore, objNull, true, 1, "GEOM", "NONE"];
if (_hit isEqualTo []) exitWith { objNull };
private _object = (_hit select 0) select 3;
if (!isNull _object && {_object isKindOf "Building"}) then { _object } else { objNull }
