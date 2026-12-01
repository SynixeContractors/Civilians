#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns whether a civilian command makes sense right now. Used by the ACE and
 * Zeus menus so only applicable actions are offered. Reads public variables only,
 * so it works on every machine.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Command: stop, carryOn, goHome, leave, calm, panic, surrender, informant, insurgent, forget <STRING>
 *
 * Return Value:
 * Available <BOOL>
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]], ["_command", "", [""]]];

if (isNull _unit || {!alive _unit}) exitWith { false };
if ((_unit getVariable ["ace_captives_isHandcuffed", false]) || {_unit getVariable ["ACE_isUnconscious", false]}) exitWith {
    (toLower _command) == "forget"
};

private _status = _unit getVariable [VAR_STATUS, ""];
private _onFoot = isNull objectParent _unit;

switch (toLower _command) do {
    // Halting is not possible while already halted or while a stronger reaction is running
    case "stop": { !(_status in ["stopped", "down", "shelter", "panic", "surrendered", "captive"]) };
    // Only offered when something actually holds the civilian back
    case "carryon": { _status in ["stopped", "down", "sentAway", "avoiding"] };
    case "gohome": { _onFoot && {!(_status in ["shelter", "panic", "surrendered", "captive"])} };
    case "leave": { _onFoot && {!(_status in ["leaving", "panic", "surrendered", "captive"])} };
    // Calming only makes sense when fear is showing
    case "calm": { _status in ["panic", "wary", "surrendered"] };
    case "panic": { !(_status in ["panic", "surrendered", "captive"]) };
    case "surrender": { !(_status in ["surrendered", "captive"]) };
    case "informant": { !(_unit getVariable [QPVAR(informant), false]) };
    case "insurgent": { !(_unit getVariable [QPVAR(insurgent), false]) };
    case "forget": { true };
    default { false };
};
