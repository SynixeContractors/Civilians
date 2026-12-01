#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Starts a reaction (see CfgCivReactions) if it outranks the current one.
 * Can be called anywhere.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Reaction: panic, wary, shelter, stop, sentAway, getDown, avoid, surrender, captive (or custom) <STRING>
 * 2: Arguments for the reaction (default: []) <ARRAY>
 *
 * Return Value:
 * Started (always false when the unit is remote) <BOOL>
 *
 * Example:
 * [_civ, "panic", [getPosATL _shooter]] call synixe_civs_brain_fnc_react
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]], ["_name", "", [""]], ["_args", [], [[]]]];

if (isNull _unit) exitWith { false };
if (!local _unit) exitWith {
    [QGVAR(react), [_unit, _name, _args], _unit] call CBA_fnc_targetEvent;
    false
};

private _state = [_unit] call FUNC(getState);
if (_state isEqualTo createHashMap) exitWith { false };

_name = toLower _name;
private _entry = GVAR(reactions) get _name;
if (isNil "_entry") exitWith {
    WARNING_1("Unknown reaction %1",_name);
    false
};
_entry params ["_fnc", "_priority", "_status"];

private _current = _state get "reaction";
if (_current == _name) exitWith {
    [_state, "update", _args] call _fnc;
    true
};
if (_current != "" && {(_state get "reactPrio") > _priority}) exitWith { false };

if (_current != "") then { [_state, false] call FUNC(endReaction) };
if ((_state get "activity") != "") then { [_state] call FUNC(endActivity) };

_state set ["reaction", _name];
_state set ["reactPrio", _priority];
_state set ["reactData", createHashMap];
_state set ["reactStart", CBA_missionTime];

private _delay = [_state, "start", _args] call _fnc;
if (_delay < 0) exitWith {
    [_state, false] call FUNC(endReaction);
    false
};

[_state, _status] call FUNC(setStatus);
_state set ["next", CBA_missionTime + _delay];
[QEVENT(reactionStarted), [_unit, _name, _args]] call CBA_fnc_localEvent;
true
