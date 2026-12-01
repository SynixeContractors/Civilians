#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activity: go and look at a point of interest (Zeus, missions or events add these).
 * actData "point" holds the interest point id.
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
        private _id = _data getOrDefault ["point", ""];
        if (_id == "") then { _id = [_state, ["interest"], 400] call FUNC(findPoint) } else {
            if !([_id] call EFUNC(maps,claim)) exitWith { _id = "" };
            (_data getOrDefault ["claims", [], true]) pushBack _id;
        };
        if (_id == "") exitWith { -1 };
        private _point = [_id] call EFUNC(maps,getPoint);
        _point params ["", "_pos", "", "_area"];
        // Gather around the edge looking in
        private _radius = if (_area isEqualTo []) then { 6 } else { (_area select 0) max 4 };
        private _target = _pos getPos [_radius + random 4, random 360];
        _data set ["focus", _pos];
        [_state, _target, ["walk", "run"] select (random 1 < 0.2)] call EFUNC(brain,move);
        _data set ["phase", "go"];
        2
    };
    case "tick": {
        private _id = (_data getOrDefault ["claims", [""]]) param [0, ""];
        if (([_id] call EFUNC(maps,getPoint)) isEqualTo []) exitWith { -1 };
        if ((_data get "phase") == "go") exitWith {
            if ([_state, 3, 300] call EFUNC(brain,arrived)) then {
                doStop _unit;
                _unit forceWalk false;
                _unit setDir (_unit getDir (_data get "focus"));
                [_unit, selectRandom (["curious"] call FUNC(animsFor))] call EFUNC(common,playAnim);
                _data set ["phase", "watch"];
                _data set ["until", CBA_missionTime + random [60, 240, 900]];
            };
            2
        };
        [-1, 10] select (CBA_missionTime < (_data get "until"))
    };
    case "end": {
        _unit forceWalk false;
    };
};
