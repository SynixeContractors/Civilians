#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Sent away (ACE "Go away"): ACE moves the unit, the brain stays out of the way, then leaves the area.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Mode <STRING>
 * 2: Arguments [position] <ARRAY>
 *
 * Return Value:
 * Delay <NUMBER>
 *
 * Public: No
 */

params ["_state", "_mode", "_args"];

private _data = _state get "reactData";

switch (_mode) do {
    case "start": {
        _data set ["until", CBA_missionTime + linearConversion [0, 1, _state get "bravery", 60, 20, true]];
        _state set ["preferLeave", true];
        5
    };
    case "update": {
        _data set ["until", CBA_missionTime + 30];
    };
    case "tick": {
        [-1, 5] select (CBA_missionTime < (_data get "until"))
    };
    case "end": {};
};
