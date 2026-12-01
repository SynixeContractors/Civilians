#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Moves a local unit into an animation the natural way when the engine can
 * (playMoveNow plays the connecting transitions), and snaps into it with
 * switchMove only if it has not got there after a moment.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Animation <STRING>
 * 2: Seconds to wait before snapping, 0 snaps at once (default: 1.5) <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_civ, "AmovPercMstpSnonWnonDnon"] call synixe_civs_common_fnc_transition
 *
 * Public: No
 */

params ["_unit", "_anim", ["_wait", 1.5]];

if (_wait <= 0) exitWith {
    [QGVAR(switchMove), [_unit, _anim]] call CBA_fnc_globalEvent;
};

private _token = (_unit getVariable [QGVAR(animToken), 0]) + 1;
_unit setVariable [QGVAR(animToken), _token];
private _from = animationState _unit;
if (_from == toLower _anim) exitWith {};
_unit playMoveNow _anim;

[{
    params ["_unit", "_anim", "_token", "_from"];
    if (!alive _unit || {(_unit getVariable [QGVAR(animToken), 0]) != _token}) exitWith {};
    if (!isNull objectParent _unit) exitWith {};
    // Still in the old animation: there was no path, snap. Anything else (on the
    // way, there, or already walking off) is left alone.
    if ((animationState _unit) == _from) then {
        [QGVAR(switchMove), [_unit, _anim]] call CBA_fnc_globalEvent;
    };
}, [_unit, _anim, _token, _from], _wait] call CBA_fnc_waitAndExecute;
