#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * ZEN context menu: applies a command to the selected / hovered civilians.
 *
 * Arguments:
 * 0: ZEN context arguments <ARRAY>
 * 1: Command <STRING>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_context", "_command"];
private _civs = [_context] call FUNC(contextTargets);

{
    // Commands only apply where they make sense, the menu hides the rest
    if ([_x, _command] call EFUNC(brain,canCommand)) then {
        switch (_command) do {
            case "panic": { [_x, 1, getPosATL _x] call EFUNC(brain,addFear) };
            case "surrender": { [_x, "surrender", [objNull]] call EFUNC(brain,react) };
            case "informant": { [QGVAR(makeInformant), [_x], _x] call CBA_fnc_targetEvent };
            case "insurgent": { [_x] call EFUNC(hostile,activateInsurgent) };
            default { [_x, _command, [-1]] call EFUNC(brain,command) };
        };
    };
} forEach _civs;
