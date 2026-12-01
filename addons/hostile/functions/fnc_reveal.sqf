#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Every machine: groups of the informant's side near the report learn about the target.
 *
 * Arguments:
 * 0: Target <OBJECT>
 * 1: Position <ARRAY>
 * 2: Side index <NUMBER>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_target", "_pos", "_sideIndex"];

private _side = SIDE_OF(_sideIndex);
{
    if (local _x && {side _x == _side} && {((leader _x) distance2D _pos) < GVAR(revealRadius)}) then {
        _x reveal [vehicle _target, 2.5];
    };
} forEach allGroups;
