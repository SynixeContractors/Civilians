#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the brain state of a local civilian. Read only for other mods, use the
 * API functions to change behaviour.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * State, empty if not managed here <HASHMAP>
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]]];

private _id = _unit getVariable QGVAR(id);
if (isNil "_id") exitWith { createHashMap };
GVAR(states) getOrDefault [_id, createHashMap]
