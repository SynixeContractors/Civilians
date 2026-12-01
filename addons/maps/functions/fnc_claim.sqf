#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Claims a slot at a point (local to the civilian owner).
 *
 * Arguments:
 * 0: Point id <STRING>
 *
 * Return Value:
 * Claimed <BOOL>
 *
 * Public: No
 */

params [["_id", "", [""]]];

private _point = GVAR(points) get _id;
if (isNil "_point") exitWith { false };
private _count = GVAR(claims) getOrDefault [_id, 0];
if (_count >= (_point select POINT_CAPACITY)) exitWith { false };
GVAR(claims) set [_id, _count + 1];
true
