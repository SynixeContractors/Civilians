#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Makes a civilian do a specific activity next (interrupting the current one).
 * Can be called anywhere.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Activity <STRING>
 * 2: Data for the activity, merged into actData (default: empty) <HASHMAP|ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_civ, "leave"] call synixe_civs_brain_fnc_doActivity
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]], ["_activity", "", [""]], ["_data", [], [createHashMap, []]]];

if (!local _unit) exitWith {
    [QGVAR(doActivity), [_unit, _activity, _data], _unit] call CBA_fnc_targetEvent;
};

private _state = [_unit] call FUNC(getState);
if (_state isEqualTo createHashMap) exitWith {};
if (_data isEqualType []) then { _data = createHashMapFromArray _data };

if ((_state get "reaction") != "" && {(_state get "reactPrio") >= PRIO_STOP}) exitWith {};
if ((_state get "reaction") != "") then { [_state, false] call FUNC(endReaction) };

[_state] call FUNC(endActivity);
_state set ["forcedActivity", toLower _activity];
_state set ["forcedData", _data];
_state set ["next", CBA_missionTime];
