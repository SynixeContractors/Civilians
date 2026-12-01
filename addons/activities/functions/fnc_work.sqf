#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activity: work around the civilian's workplace (construction site, farm, shop...).
 * Moves between spots in the work area playing job specific animations.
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
        private _work = [_state] call FUNC(anchorArea);
        if (_work isEqualTo []) then {
            // No workplace yet: find one of the role's point types and make it the anchor
            private _id = [_state, (_state get "role") get "pointTypes", 400] call FUNC(findPoint);
            if (_id != "") then {
                _state set ["anchor", ["point", _id]];
                _work = [_state] call FUNC(anchorArea);
            };
        };
        if (_work isEqualTo []) exitWith { -1 };
        _work params ["_type", "_area"];
        if (_type == "") then { _type = ((_state get "role") get "pointTypes") param [0, "default"] };
        _data set ["type", _type];
        _data set ["area", _area];
        _data set ["phase", "next"];
        _data set ["until", CBA_missionTime + random [600, 1200, 2400]];
        0.5
    };
    case "tick": {
        if (CBA_missionTime > (_data get "until")) exitWith { -1 };
        switch (_data get "phase") do {
            case "next": {
                private _pos = [(_data get "area") select 0, 0, 0, _data get "area"] call FUNC(randomNear);
                if (_pos isEqualTo []) then { _pos = (_data get "area") select 0 };
                [_state, _pos, "walk"] call EFUNC(brain,move);
                _data set ["phase", "go"];
                2
            };
            case "go": {
                if ([_state, 2.5, 120] call EFUNC(brain,arrived)) then {
                    doStop _unit;
                    _unit forceWalk false;
                    [_unit, selectRandom (["work", _data get "type"] call FUNC(animsFor))] call EFUNC(common,playAnim);
                    _data set ["phase", "working"];
                    // Keep busy where players can see, settle in where they cannot
                    private _busy = [getPosATL _unit, 150] call EFUNC(common,playersNear);
                    _data set ["spotUntil", CBA_missionTime + (if (_busy) then { random [15, 35, 70] } else { random [30, 75, 180] })];
                };
                2
            };
            default {
                if (CBA_missionTime > (_data get "spotUntil")) then { _data set ["phase", "next"] };
                5
            };
        };
    };
    case "end": {
        _unit forceWalk false;
    };
};
