#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Releases a civilian from the system. The unit stays in the world as a normal AI.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_civ] call synixe_civs_brain_fnc_forget
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]]];

if (!local _unit) exitWith {
    [QGVAR(command), [_unit, "forget"], _unit] call CBA_fnc_targetEvent;
};

private _id = _unit getVariable QGVAR(id);
if (isNil "_id") exitWith {};
[_id] call FUNC(cleanup);

[_unit] call EFUNC(common,stopAnim);
{ _unit enableAI _x } forEach ["FSM", "TARGET", "AUTOTARGET", "AUTOCOMBAT", "COVER", "SUPPRESSION", "RADIOPROTOCOL", "WEAPONAIM", "AIMINGERROR", "MOVE", "PATH", "ANIM"];
_unit forceSpeed -1;
_unit forceWalk false;
_unit setUnitPos "AUTO";
_unit setVariable [VAR_MANAGED, false, true];
_unit setVariable [VAR_STATUS, nil, true];
[QEVENT(civForgotten), [_unit]] call CBA_fnc_globalEvent;
