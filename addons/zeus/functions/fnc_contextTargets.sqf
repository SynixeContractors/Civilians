#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * ZEN context menu: the managed civilians the menu applies to. Vehicles give their crew.
 *
 * Arguments:
 * 0: ZEN context arguments <ARRAY>
 *
 * Return Value:
 * Civilians <ARRAY>
 *
 * Public: No
 */

params ["_context"];
_context params ["", ["_objects", []], "", "", "", ["_hovered", objNull]];

private _civs = [];
{
    if (_x isEqualType objNull && {!isNull _x}) then {
        if (_x isKindOf "CAManBase") then {
            if (IS_MANAGED(_x)) then { _civs pushBackUnique _x };
        } else {
            { if (IS_MANAGED(_x)) then { _civs pushBackUnique _x } } forEach crew _x;
        };
    };
} forEach (_objects + [_hovered]);
_civs
