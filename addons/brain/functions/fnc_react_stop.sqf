#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Stop: halt (on foot or driving) until told to carry on or bored.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Mode <STRING>
 * 2: Arguments [seconds, -1 for a time based on bravery] <ARRAY>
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
        private _time = _args param [0, -1];
        if (_time < 0) then { _time = linearConversion [0, 1, _state get "bravery", 600, 60, true] };
        _data set ["until", CBA_missionTime + _time];
        private _vehicle = objectParent _unit;
        if (!isNull _vehicle) then {
            if (driver _vehicle == _unit) then { _vehicle limitSpeed 0 };
        };
        doStop _unit;
        _unit disableAI "MOVE";
        1
    };
    case "update": {
        _data set ["until", CBA_missionTime + (_args param [0, 120])];
    };
    case "tick": {
        [-1, 2] select (CBA_missionTime < (_data get "until"))
    };
    case "end": {
        _unit enableAI "MOVE";
        private _vehicle = objectParent _unit;
        if (!isNull _vehicle && {driver _vehicle == _unit}) then { _vehicle limitSpeed -1 };
    };
};
