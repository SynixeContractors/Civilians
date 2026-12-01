#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activity: go to a nearby place (cafe, shop, square, bench, church...) and spend time there.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Mode <STRING>
 *
 * Return Value:
 * Delay / can <NUMBER|BOOL>
 *
 * Public: No
 */

params ["_state", "_mode"];

private _unit = _state get "unit";
private _data = _state get "actData";

switch (_mode) do {
    case "can": { isNull objectParent _unit };
    case "start": {
        private _types = getArray (configFile >> "CfgCivActivities" >> "visit" >> "types");
        // Point roles prefer the place types they belong to
        private _roleTypes = (_state get "role") get "pointTypes";
        if (_roleTypes isNotEqualTo [] && {random 1 < 0.6}) then { _types = _roleTypes };
        private _id = [_state, _types, 450] call FUNC(findPoint);
        if (_id == "") exitWith { -1 };
        private _point = [_id] call EFUNC(maps,getPoint);
        _point params ["_type", "_pos", "_dir", "_area"];
        private _target = if (_area isEqualTo []) then {
            _pos getPos [random 3, random 360]
        } else {
            _area params ["_a", "_b", "_angle", "_rect"];
            [[_pos, _a, _b, _angle, _rect]] call EFUNC(common,randomPosInArea)
        };
        if (_target isEqualTo []) then { _target = _pos };
        [_state, _target, "walk"] call EFUNC(brain,move);
        _data set ["type", _type];
        _data set ["center", _pos];
        _data set ["area", _area];
        _data set ["phase", "go"];
        _data set ["until", 1e9];
        2
    };
    case "tick": {
        private _phase = _data get "phase";
        if (_phase == "go" || {_phase == "shuffle"}) exitWith {
            if ([_state, 2.5, 400] call EFUNC(brain,arrived)) then {
                doStop _unit;
                _unit forceWalk false;
                // The stay starts on arrival, not when they set off
                if (_phase == "go") then { _data set ["until", CBA_missionTime + random [60, 180, 600]] };
                if (_phase == "shuffle") then { _unit setDir ((_unit getDir (_data get "center")) + random [-60, 0, 60]) };
                [_unit, selectRandom (["visit", _data get "type"] call FUNC(animsFor))] call EFUNC(common,playAnim);
                _data set ["phase", "stay"];
                [_data] call FUNC(visitPace);
            };
            3
        };
        if (CBA_missionTime > (_data get "until")) exitWith { -1 };
        // Browse: step to another spot at the place now and then, or change pose
        if (CBA_missionTime > (_data get "nextAt")) then {
            if (random 1 < 0.5) then {
                private _center = _data get "center";
                private _area = _data get "area";
                private _pos = if (_area isEqualTo []) then {
                    [_center, 2, 8] call FUNC(randomNear)
                } else {
                    _area params ["_a", "_b", "_angle", "_rect"];
                    [[_center, _a, _b, _angle, _rect]] call EFUNC(common,randomPosInArea)
                };
                if (_pos isNotEqualTo []) then {
                    [_unit] call EFUNC(common,stopAnim);
                    [_state, _pos, "walk"] call EFUNC(brain,move);
                    _data set ["phase", "shuffle"];
                };
            } else {
                [_unit, selectRandom (["visit", _data get "type"] call FUNC(animsFor))] call EFUNC(common,playAnim);
            };
            [_data] call FUNC(visitPace);
        };
        5
    };
    case "end": {
        _unit forceWalk false;
    };
};
