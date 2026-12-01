#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Per frame scheduler. Thinks for as many due civilians as the budget allows.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _count = count GVAR(civs);
if (_count == 0) exitWith {};

private _start = diag_tickTime;
private _budget = GVAR(budget) / 1000;
private _now = CBA_missionTime;
private _checked = 0;

while {_checked < _count && {(diag_tickTime - _start) < _budget}} do {
    GVAR(index) = (GVAR(index) + 1) % _count;
    (GVAR(civs) select GVAR(index)) params ["_unit", "_id"];
    if (isNull _unit || {!alive _unit} || {!local _unit}) then {
        [_id] call FUNC(cleanup);
        _count = count GVAR(civs);
        if (_count == 0) exitWith {};
    } else {
        private _state = GVAR(states) get _id;
        if (_now >= (_state get "next")) then {
            [_state] call FUNC(think);
        };
    };
    _checked = _checked + 1;
};
