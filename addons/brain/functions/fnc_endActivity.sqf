#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Ends the current activity and releases everything it claimed.
 *
 * Arguments:
 * 0: State <HASHMAP>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_state"];

private _name = _state get "activity";
if (_name == "") exitWith {};
_state set ["activity", ""];

private _entry = GVAR(activities) get _name;
if (!isNil "_entry") then { [_state, "end"] call (_entry select 0) };

private _data = _state get "actData";
{ [_x] call EFUNC(maps,release) } forEach (_data getOrDefault ["claims", []]);
_state set ["actData", createHashMap];

private _unit = _state get "unit";
if (!isNull _unit) then { [_unit] call EFUNC(common,stopAnim) };
[_state, ""] call FUNC(setStatus);
