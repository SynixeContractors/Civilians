#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Ends a protest, protesters go home. Can be called anywhere.
 *
 * Arguments:
 * 0: Protest id <STRING>
 * 1: Dispersed (raises protestDispersed instead of protestEnded) (default: false) <BOOL>
 *
 * Return Value:
 * None
 *
 * Public: Yes
 */

params [["_id", "", [""]], ["_dispersed", false, [false]]];

if (!isServer) exitWith {
    [QGVAR(stopProtest), _this] call CBA_fnc_serverEvent;
};

private _idx = GVAR(protests) findIf { (_x select PROTEST_ID) == _id };
if (_idx == -1) exitWith {};
private _protest = GVAR(protests) deleteAt _idx;
publicVariable QGVAR(protests);

private _interest = missionNamespace getVariable [format [QGVAR(interest_%1), _id], ""];
if (_interest != "") then { [_interest] call EFUNC(maps,removePointGlobal) };

[[QEVENT(protestEnded), QEVENT(protestDispersed)] select _dispersed, [_id, _protest select PROTEST_POS]] call CBA_fnc_globalEvent;
