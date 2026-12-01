#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Civilians who see someone die nearby are frightened.
 *
 * Arguments:
 * 0: Killed <OBJECT>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_killed"];

if (GVAR(civs) isEqualTo [] || {!(_killed isKindOf "CAManBase")}) exitWith {};

private _pos = getPosATL _killed;
private _eye = (AGLToASL _pos) vectorAdd [0, 0, 1];
{
    _x params ["_unit"];
    if (!isNull _unit && {_unit != _killed} && {alive _unit} && {(_unit distance2D _pos) < 50}) then {
        if (([_unit, "VIEW", _killed] checkVisibility [eyePos _unit, _eye]) > 0.2 || {(_unit distance2D _pos) < 10}) then {
            [_unit, linearConversion [0, 50, _unit distance2D _pos, 0.9, 0.35, true], _pos, "death"] call FUNC(addFear);
        };
    };
} forEach GVAR(civs);
