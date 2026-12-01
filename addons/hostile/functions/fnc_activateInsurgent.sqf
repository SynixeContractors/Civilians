#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Turns a civilian into an armed insurgent. Can be called anywhere.
 * Works on any managed civilian, insurgent flag or not.
 *
 * Arguments:
 * 0: Civilian <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_civ] call synixe_civs_hostile_fnc_activateInsurgent
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]]];

if (isNull _unit || {!alive _unit}) exitWith {};
if (!local _unit) exitWith {
    [QGVAR(activate), [_unit], _unit] call CBA_fnc_targetEvent;
};

private _state = [_unit] call EFUNC(brain,getState);
private _pick = _state getOrDefault ["weapon", []];
if (_pick isEqualTo []) then { _pick = selectRandom ((GVAR(insurgentWeapons) splitString ", ") apply { _x splitString ":" }) };

[_unit] call EFUNC(brain,forget);
[_unit] call EFUNC(common,stopAnim);
if (!isNull objectParent _unit) then { moveOut _unit };

private _group = createGroup [SIDE_OF(GVAR(insurgentSide)), true];
[_unit] joinSilent _group;
if (!isNil "_pick") then {
    _pick params ["_weapon", ["_magazine", ""]];
    if (_magazine != "") then { _unit addMagazines [_magazine, 3] };
    _unit addWeapon _weapon;
    _unit selectWeapon _weapon;
};
_group setBehaviour "COMBAT";
_group setCombatMode "RED";
_unit setVariable [QPVAR(insurgent), true, true];

{
    if (isPlayer _x) then { _group reveal [_x, 4] };
} forEach (_unit nearEntities ["CAManBase", 150]);

[QEVENT(insurgentActivated), [_unit]] call CBA_fnc_globalEvent;
