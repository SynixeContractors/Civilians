#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Pauses or resumes ambient spawning. Existing civilians are kept. Can be called anywhere.
 *
 * Arguments:
 * 0: Enabled <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [false] call synixe_civs_spawner_fnc_setEnabled
 *
 * Public: Yes
 */

params [["_enabled", true, [true]]];

if (!isServer) exitWith {
    [QGVAR(setEnabled), [_enabled]] call CBA_fnc_serverEvent;
};
GVAR(active) = _enabled;
publicVariable QGVAR(active);
private _word = ["paused", "resumed"] select _enabled;
INFO_1("Civilian spawning %1",_word);
[QEVENT(spawningToggled), [_enabled]] call CBA_fnc_globalEvent;
