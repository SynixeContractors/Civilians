#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activity: sit down somewhere nice nearby, or right here.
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
    case "can": { isNull objectParent _unit && {!isOnRoad _unit} };
    case "start": {
        private _id = [_state, ["relax"], 80] call FUNC(findPoint);
        if (_id != "") then {
            [_state, ([_id] call EFUNC(maps,getPoint)) select 1, "walk"] call EFUNC(brain,move);
            _data set ["phase", "go"];
        } else {
            _data set ["phase", "sit"];
        };
        1
    };
    case "tick": {
        if ((_data get "phase") == "go") exitWith {
            if ([_state, 2, 120] call EFUNC(brain,arrived)) then { _data set ["phase", "sit"] };
            2
        };
        if ((_data get "phase") == "sit") exitWith {
            doStop _unit;
            _unit forceWalk false;
            [_unit, selectRandom (["sit"] call FUNC(animsFor))] call EFUNC(common,playAnim);
            _data set ["phase", "sitting"];
            private _busy = [getPosATL _unit, 150] call EFUNC(common,playersNear);
            _data set ["until", CBA_missionTime + (if (_busy) then { random [25, 60, 120] } else { random [60, 150, 400] })];
            10
        };
        [-1, 10] select (CBA_missionTime < (_data get "until"))
    };
    case "end": {
        _unit forceWalk false;
    };
};
