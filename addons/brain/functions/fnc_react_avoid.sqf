#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Avoid: step aside from a honking car or a low helicopter.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Mode <STRING>
 * 2: Arguments [source position, source velocity] <ARRAY>
 *
 * Return Value:
 * Delay <NUMBER>
 *
 * Public: No
 */

params ["_state", "_mode", "_args"];

private _unit = _state get "unit";
private _data = _state get "reactData";

switch (_mode) do {
    case "start": {
        if (!isNull objectParent _unit) exitWith { -1 };
        _args params [["_source", getPosATL _unit], ["_velocity", [0, 0, 0]]];
        private _pos = getPosATL _unit;
        private _flat = [_velocity select 0, _velocity select 1, 0];
        private _dir = if (vectorMagnitude _flat < 2) then {
            _source getDir _unit
        } else {
            // Perpendicular to the path, on whichever side the civilian already is
            private _heading = (_flat select 0) atan2 (_flat select 1);
            private _side = [-90, 90] select ((((_source getDir _unit) - _heading + 360) % 360) < 180);
            _heading + _side
        };
        [_state, _pos getPos [8 + random 12, _dir], "sprint"] call FUNC(move);
        _data set ["until", CBA_missionTime + 6 + random 6];
        1
    };
    case "update": {
        _data set ["until", CBA_missionTime + 4];
    };
    case "tick": {
        if ([_state, 2, 12] call FUNC(arrived)) then { doStop _unit; _unit forceSpeed -1 };
        [-1, 1] select (CBA_missionTime < (_data get "until"))
    };
    case "end": {
        _unit forceSpeed -1;
    };
};
