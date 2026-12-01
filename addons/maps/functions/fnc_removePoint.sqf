#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Removes a map point on this machine.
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

private _point = GVAR(points) deleteAt _id;
if (isNil "_point") exitWith {};

private _type = _point select POINT_TYPE;
private _list = GVAR(byType) getOrDefault [_type, []];
_list deleteAt (_list find _id);
{
    private _idx = _y find _id;
    if (_idx != -1) then { _y deleteAt _idx };
} forEach GVAR(byCell);
GVAR(claims) deleteAt _id;

[QEVENT(pointRemoved), [_id, _type]] call CBA_fnc_localEvent;
