#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activity: a day at the beach. Lie down or sit for a while, fidget, then wander
 * along the sand to another spot, or go for a swim. Plays out faster when players
 * are close, so people look busier when someone is watching.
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
    case "can": { isNull objectParent _unit && {rain < 0.2} };
    case "start": {
        private _beach = [_state] call FUNC(anchorArea);
        if (_beach isEqualTo [] || {!((_beach select 0) in ["beach", ""])}) then {
            private _id = [_state, ["beach"], 500] call FUNC(findPoint);
            if (_id != "") then {
                _state set ["anchor", ["point", _id]];
                _beach = [_state] call FUNC(anchorArea);
            };
        };
        if (_beach isEqualTo []) exitWith { -1 };
        private _area = _beach select 1;
        private _pointDir = if ((_beach select 2) != "") then { ([_beach select 2] call EFUNC(maps,getPoint)) select 2 } else { _area select 3 };
        _data set ["area", _area];
        _data set ["seaDir", _pointDir];
        _data set ["phase", "next"];
        _data set ["until", CBA_missionTime + random [900, 1800, 3600]];
        0.5
    };
    case "tick": {
        if (CBA_missionTime > (_data get "until")) exitWith { -1 };
        // Busier when someone is around to see it
        private _busy = [getPosATL _unit, 150] call EFUNC(common,playersNear);
        switch (_data get "phase") do {
            case "next": {
                private _area = _data get "area";
                if (random 1 < 0.15 && {(_state get "bravery") > 0.2}) then {
                    // Swim out
                    private _from = [_area] call EFUNC(common,randomPosInArea);
                    if (_from isEqualTo []) then { _from = _area select 0 };
                    private _pos = _from getPos [25 + random 30, _data get "seaDir"];
                    [_state, _pos, "run"] call EFUNC(brain,move);
                    _data set ["phase", "swim"];
                } else {
                    // Stroll to another spot on the sand
                    private _pos = [_area] call EFUNC(common,randomPosInArea);
                    if (_pos isEqualTo []) then { _pos = _area select 0 };
                    [_state, _pos, "walk"] call EFUNC(brain,move);
                    _data set ["phase", "go"];
                };
                2
            };
            case "go": {
                if ([_state, 2.5, 150] call EFUNC(brain,arrived)) then {
                    doStop _unit;
                    _unit forceWalk false;
                    _unit setDir ((_data get "seaDir") + random [-30, 0, 30]);
                    [_unit, selectRandom (["beach"] call FUNC(animsFor))] call EFUNC(common,playAnim);
                    _data set ["phase", "relax"];
                    _data set ["nextMove", CBA_missionTime + (if (_busy) then { random [20, 40, 70] } else { random [60, 150, 300] })];
                    _data set ["fidgetAt", CBA_missionTime + random [10, 20, 40]];
                };
                2
            };
            case "swim": {
                if ([_state, 4, 90] call EFUNC(brain,arrived)) then {
                    _data set ["phase", "swimming"];
                    _data set ["spotUntil", CBA_missionTime + random [20, 60, 120]];
                };
                3
            };
            case "swimming": {
                if (CBA_missionTime > (_data get "spotUntil")) then { _data set ["phase", "next"] };
                5
            };
            case "relax": {
                // Time to get up and wander somewhere else on the sand
                if (CBA_missionTime > (_data get "nextMove")) exitWith {
                    _data set ["phase", "next"];
                    0.5
                };
                // Shift position every so often so nobody is frozen in one pose
                if (CBA_missionTime > (_data get "fidgetAt")) then {
                    _data set ["fidgetAt", CBA_missionTime + (if (_busy) then { random [8, 15, 25] } else { random [20, 40, 80] })];
                    [_unit, selectRandom (["beach"] call FUNC(animsFor))] call EFUNC(common,playAnim);
                };
                5
            };
            default {
                _data set ["phase", "next"];
                1
            };
        };
    };
    case "end": {
        _unit forceWalk false;
    };
};
