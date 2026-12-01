#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activity: fish from a pier or the shore, facing the water.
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
        private _id = "";
        (_state get "anchor") params ["_type", "_anchor"];
        if (_type == "point" && {_anchor isEqualType ""} && {(([_anchor] call EFUNC(maps,getPoint)) param [0, ""]) == "fish"}) then {
            if ([_anchor] call EFUNC(maps,claim)) then {
                _id = _anchor;
                ((_state get "actData") getOrDefault ["claims", [], true]) pushBack _id;
            };
        };
        if (_id == "") then { _id = [_state, ["fish"], 500] call FUNC(findPoint) };
        if (_id == "") exitWith { -1 };
        private _point = [_id] call EFUNC(maps,getPoint);
        _data set ["dir", _point select 2];
        [_state, (_point select 1) getPos [random 2, random 360], "walk"] call EFUNC(brain,move);
        _data set ["phase", "go"];
        2
    };
    case "tick": {
        if ((_data get "phase") == "go") exitWith {
            if ([_state, 2, 200] call EFUNC(brain,arrived)) then {
                doStop _unit;
                _unit forceWalk false;
                _unit setDir (_data get "dir");
                [_unit, selectRandom (["fish"] call FUNC(animsFor))] call EFUNC(common,playAnim);
                _data set ["phase", "fish"];
                _data set ["until", CBA_missionTime + random [600, 1500, 3000]];
            };
            3
        };
        [-1, 20] select (CBA_missionTime < (_data get "until"))
    };
    case "end": {
        _unit forceWalk false;
    };
};
