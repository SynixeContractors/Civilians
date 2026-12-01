#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Gives a civilian an order. Can be called anywhere.
 *   stop [seconds]   - halt (vehicles too)
 *   carryOn          - resume normal life after being stopped, sent away, scared...
 *   goHome           - go inside and stay there for a while
 *   leave            - leave the area
 *   calm             - calm down (ends panic and surrender unless still threatened)
 *   forget           - release from the system
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Command <STRING>
 * 2: Arguments (default: []) <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_civ, "goHome"] call synixe_civs_brain_fnc_command
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]], ["_command", "", [""]], ["_args", [], [[]]]];

if (isNull _unit) exitWith {};
if (!local _unit) exitWith {
    [QGVAR(command), _this, _unit] call CBA_fnc_targetEvent;
};

if (_command == "forget") exitWith { [_unit] call FUNC(forget) };

private _state = [_unit] call FUNC(getState);
if (_state isEqualTo createHashMap) exitWith {};

switch (toLower _command) do {
    case "stop": {
        [_unit, "stop", _args] call FUNC(react);
    };
    case "carryon": {
        if ((_state get "reaction") in ["stop", "sentaway", "getdown", "avoid", "wary", "shelter"]) then {
            [_state] call FUNC(endReaction);
            _state set ["next", CBA_missionTime];
        };
    };
    case "gohome": {
        [_unit, "shelter", [true]] call FUNC(react);
    };
    case "leave": {
        _state set ["preferLeave", true];
        [_unit, "leave"] call FUNC(doActivity);
    };
    case "calm": {
        _state set ["fear", 0];
        if ((_state get "reaction") in ["panic", "wary", "surrender"]) then {
            [_state] call FUNC(endReaction);
            _state set ["next", CBA_missionTime];
        };
    };
    default {
        WARNING_1("Unknown civilian command %1",_command);
    };
};
