#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Ends the current reaction.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Raise the reactionEnded event (default: true) <BOOL>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_state", ["_event", true]];

private _name = _state get "reaction";
if (_name == "") exitWith {};

private _entry = GVAR(reactions) get _name;
if (!isNil "_entry") then { [_state, "end", []] call (_entry select 0) };

_state set ["reaction", ""];
_state set ["reactPrio", -1];
_state set ["reactData", createHashMap];

private _unit = _state get "unit";
if (!isNull _unit) then { [_unit] call EFUNC(common,stopAnim) };
[_state, ""] call FUNC(setStatus);
if (_event) then { [QEVENT(reactionEnded), [_unit, _name]] call CBA_fnc_localEvent };
