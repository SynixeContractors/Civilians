#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Owner side: creates at most one queued spawn per frame to avoid hitches.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

if (GVAR(queue) isEqualTo []) exitWith {};
(GVAR(queue) deleteAt 0) params ["_kind", "_data"];

private _code = GVAR(kinds) get _kind;
if (isNil "_code") exitWith { WARNING_1("Unknown spawn kind %1",_kind) };
_data call _code;
