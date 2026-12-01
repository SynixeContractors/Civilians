#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Stops an ambient animation started with synixe_civs_common_fnc_playAnim.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Reset to standing (default: true) <BOOL>
 *
 * Return Value:
 * None
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]], ["_reset", true, [true]]];

if (isNull _unit) exitWith {};

private _eh = _unit getVariable [QGVAR(animEH), -1];
if (_eh >= 0) then { _unit removeEventHandler ["AnimDone", _eh] };
private _data = _unit getVariable [QGVAR(anim), []];
_unit setVariable [QGVAR(animEH), nil];
_unit setVariable [QGVAR(anim), nil];

if (_reset && {_data isNotEqualTo []} && {alive _unit} && {isNull objectParent _unit}) then {
    // Get up the natural way where there is one, snap out of the rest quickly
    [_unit, "AmovPercMstpSnonWnonDnon", [0.4, 2] select (_data param [2, false])] call FUNC(transition);
};
