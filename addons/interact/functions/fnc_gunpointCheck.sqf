#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Client: detects the player aiming at a civilian (or a civilian vehicle) for
 * a moment and tells the civilian's owner.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _player = call CBA_fnc_currentUnit;
private _weapon = currentWeapon _player;
if (
    !alive _player
    || {!isNull objectParent _player}
    || {_weapon == ""}
    || {weaponLowered _player}
    || {_weapon == binocular _player}
) exitWith { GVAR(aimTarget) = objNull };

private _target = cursorObject;
if (isNull _target) exitWith { GVAR(aimTarget) = objNull };

private _civs = if (_target isKindOf "CAManBase") then { [_target] } else { crew _target };
_civs = _civs select { IS_CIV_TARGET(_x) && {alive _x} };
if (_civs isEqualTo [] || {(_player distance _target) > 80}) exitWith { GVAR(aimTarget) = objNull };

// Has to be a real aim, not a sweep past
private _toTarget = (aimPos _target) vectorDiff (eyePos _player);
if (acos ((_player weaponDirection _weapon) vectorCos _toTarget) > 8) exitWith { GVAR(aimTarget) = objNull };

if (isNil QGVAR(aimTarget) || {GVAR(aimTarget) != _target}) exitWith {
    GVAR(aimTarget) = _target;
    GVAR(aimSince) = CBA_missionTime;
};
if (CBA_missionTime - GVAR(aimSince) < 0.6) exitWith {};

// Civilians have to notice it
{
    private _civ = _x;
    private _distance = _player distance _civ;
    private _facing = acos ((eyeDirection _civ) vectorCos ((eyePos _player) vectorDiff (eyePos _civ)));
    if (_distance < 8 || {_facing < 75}) then {
        [QGVAR(gunpoint), [_civ, _player, CBA_missionTime - GVAR(aimSince)], _civ] call CBA_fnc_targetEvent;
    };
} forEach _civs;
