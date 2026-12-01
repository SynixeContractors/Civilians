#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Wary: stop, look towards the noise, maybe crouch, then carry on.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Mode <STRING>
 * 2: Arguments [threat position] <ARRAY>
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
        private _threat = _args param [0, _state get "threatPos"];
        doStop _unit;
        if (_threat isNotEqualTo []) then { _unit doWatch _threat };
        if ((_state get "fear") > GVAR(panicThreshold) * 0.6) then {
            _unit setUnitPos "MIDDLE";
        } else {
            [_unit, "Shocked"] call EFUNC(common,playAnim);
        };
        _data set ["until", CBA_missionTime + 6 + random 12];
        1
    };
    case "update": {
        _data set ["until", CBA_missionTime + 6 + random 8];
    };
    case "tick": {
        [-1, 1] select (CBA_missionTime < (_data get "until"))
    };
    case "end": {
        _unit doWatch objNull;
        _unit setUnitPos "AUTO";
    };
};
