#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Starts an activity. The built in "idle" activity always succeeds.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Activity name <STRING>
 *
 * Return Value:
 * Delay to the first tick, -1 if the activity could not start <NUMBER>
 *
 * Public: No
 */

params ["_state", "_name"];

if ((_state get "activity") != "") then { [_state] call FUNC(endActivity) };

if (_name == "idle") exitWith {
    _state set ["activity", ""];
    _state set ["lastActivity", "idle"];
    doStop (_state get "unit");
    5 + random 10
};

private _entry = GVAR(activities) get _name;
if (isNil "_entry") exitWith { -1 };
_entry params ["_fnc", "_options"];

_state set ["actData", createHashMap];
private _forcedData = _state getOrDefault ["forcedData", createHashMap];
_state deleteAt "forcedData";
(_state get "actData") merge _forcedData;
if !([_state, "can"] call _fnc) exitWith { -1 };

_state set ["activity", _name];
_state set ["actStart", CBA_missionTime];
private _delay = [_state, "start"] call _fnc;
if (_delay < 0) exitWith {
    [_state, "end"] call _fnc;
    _state set ["activity", ""];
    -1
};

_state set ["lastActivity", _name];
[_state, _options getOrDefault ["status", ""]] call FUNC(setStatus);
[QEVENT(activityStarted), [_state get "unit", _name]] call CBA_fnc_localEvent;
_delay
