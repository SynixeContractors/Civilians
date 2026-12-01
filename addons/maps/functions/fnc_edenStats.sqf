#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Eden: shows how many map points of each type are placed.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _counts = createHashMap;
{
    if (_x isKindOf QGVAR(pointBase)) then {
        private _type = getText (configOf _x >> QGVAR(type));
        _counts set [_type, (_counts getOrDefault [_type, 0]) + 1];
    };
} forEach (all3DENEntities select 3);

if (_counts isEqualTo createHashMap) exitWith {
    ["No civilian map points placed", 1] call BIS_fnc_3DENNotification;
};
private _parts = (keys _counts) apply { format ["%1: %2", _x, _counts get _x] };
_parts sort true;
[_parts joinString ", ", 0, 10] call BIS_fnc_3DENNotification;
