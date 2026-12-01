#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activity: stay with a companion (partner, friend, child) wherever they go.
 * The companion is set in actData "partner" (or state "companion").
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
private _partner = _data getOrDefault ["partner", _state getOrDefault ["companion", objNull]];

switch (_mode) do {
    case "can": { !isNull _partner && {alive _partner} && {isNull objectParent _unit} };
    case "start": {
        _state set ["companion", _partner];
        _data set ["partner", _partner];
        0.5
    };
    case "tick": {
        if (isNull _partner || {!alive _partner}) exitWith {
            _state set ["companion", objNull];
            _state set ["fear", (_state get "fear") + 0.3];
            -1
        };
        if (!isNull objectParent _partner) exitWith { 3 };
        private _dist = _unit distance2D _partner;
        if (_dist > 3.5) then {
            [_state, (getPosATL _partner) getPos [1.5, (getDir _partner) + 120 + random 120], ["walk", "run"] select (_dist > 25)] call EFUNC(brain,move);
            _data set ["idle", false];
        } else {
            if (speed _partner < 0.5 && {!(_data getOrDefault ["idle", false])}) then {
                doStop _unit;
                _unit forceWalk false;
                _unit setDir (_unit getDir _partner);
                [_unit, selectRandom ["Stand", "Listen", "HandsBack"]] call EFUNC(common,playAnim);
                _data set ["idle", true];
            };
        };
        2
    };
    case "end": {
        _unit forceWalk false;
    };
};
