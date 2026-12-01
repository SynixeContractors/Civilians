#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Captive / unconscious: do nothing until released or awake.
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

params ["_state", "_mode"];

private _unit = _state get "unit";

switch (_mode) do {
    case "start": { 3 };
    case "update": {};
    case "tick": {
        if (
            (_unit getVariable ["ace_captives_isHandcuffed", false])
            || {_unit getVariable ["ACE_isUnconscious", false]}
            || {lifeState _unit == "INCAPACITATED"}
            || {!isNull attachedTo _unit}
        ) exitWith { 3 };
        -1
    };
    case "end": {
        // Freed or woken up: frightened, wants to get away
        _state set ["preferLeave", true];
        _state set ["fear", GVAR(panicThreshold) * 0.8];
    };
};
