#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Creates a civilian unit for a role, alone in its own group. Owner side.
 *
 * Arguments:
 * 0: Role name <STRING>
 * 1: Position ATL <ARRAY>
 * 2: Direction (default: random) <NUMBER>
 *
 * Return Value:
 * Unit, objNull on failure <OBJECT>
 *
 * Public: No
 */

params ["_roleName", "_pos", ["_dir", random 360]];

private _role = [_roleName] call EFUNC(common,getRole);
private _class = [_role getOrDefault ["classes", []], _role getOrDefault ["classWeights", []]] call EFUNC(common,selectWeighted);
if (isNil "_class") exitWith {
    WARNING_1("Role %1 has no unit classes",_roleName);
    objNull
};

private _group = createGroup [civilian, true];
if (isNull _group) exitWith {
    WARNING("Could not create a civilian group (group limit reached?)");
    objNull
};

private _unit = _group createUnit [_class, _pos, [], 0, "CAN_COLLIDE"];
_unit setDir _dir;
_unit setPosATL _pos;
_unit
