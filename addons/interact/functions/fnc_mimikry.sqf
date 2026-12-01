#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Client: hints for civilian side players about what AI civilians would react to.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

[QGVAR(gunpoint), {
    params ["_unit"];
    [_unit, "Someone is aiming at you. Civilians would put their hands up or run."] call FUNC(mimikryHint);
}] call CBA_fnc_addEventHandler;
[QEGVAR(brain,react), {
    params ["_unit", "_reaction"];
    private _text = switch (toLower _reaction) do {
        case "avoid": { "Something is coming at you. Civilians would step aside." };
        case "stop": { "You are being told to stop." };
        default { "" };
    };
    if (_text != "") then { [_unit, _text] call FUNC(mimikryHint) };
}] call CBA_fnc_addEventHandler;
[QEGVAR(brain,command), {
    params ["_unit", "_command"];
    private _text = switch (toLower _command) do {
        case "stop": { "You are being told to stop." };
        case "carryon": { "You are being told to carry on." };
        case "gohome": { "You are being told to go home." };
        case "leave": { "You are being told to leave." };
        default { "" };
    };
    if (_text != "") then { [_unit, _text] call FUNC(mimikryHint) };
}] call CBA_fnc_addEventHandler;
["ace_interaction_sendAway", {
    params ["_unit"];
    [_unit, "You are being told to go away."] call FUNC(mimikryHint);
}] call CBA_fnc_addEventHandler;
["ace_interaction_getDown", {
    params ["_unit"];
    [_unit, "You are being told to get down."] call FUNC(mimikryHint);
}] call CBA_fnc_addEventHandler;
