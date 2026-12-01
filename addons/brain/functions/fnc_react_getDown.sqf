#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Get down (ACE): stay on the ground for a while.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Mode <STRING>
 * 2: Arguments <ARRAY>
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
        doStop _unit;
        _unit setUnitPos "DOWN";
        _data set ["until", CBA_missionTime + linearConversion [0, 1, _state get "bravery", 900, 120, true]];
        2
    };
    case "update": {
        _data set ["until", CBA_missionTime + 300];
    };
    case "tick": {
        [-1, 5] select (CBA_missionTime < (_data get "until"))
    };
    case "end": {
        _unit setUnitPos "AUTO";
    };
};
