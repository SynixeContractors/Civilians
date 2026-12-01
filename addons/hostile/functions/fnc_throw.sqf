#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Makes a civilian throw something harmless at a target, using the engine's
 * throw animation. The thrown object's flight is aimed at the target.
 *
 * Arguments:
 * 0: Thrower <OBJECT>
 * 1: Target <OBJECT>
 * 2: Throwable magazine (CfgThrowables.hpp) <STRING>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_unit", "_target", "_magazine"];

if (!local _unit || {!isClass (configFile >> "CfgMagazines" >> _magazine)}) exitWith {};
private _muzzle = _magazine regexReplace ["^(.*)_([^_]+)$", "$1_muzzle_$2"];

[_unit] call EFUNC(common,stopAnim);
if !("Throw" in weapons _unit) then { _unit addWeapon "Throw" };
_unit addMagazine _magazine;
_unit setDir (_unit getDir _target);
_unit doWatch _target;
_unit setVariable [QGVAR(throwTarget), _target];

if (_unit getVariable [QGVAR(throwEH), -1] == -1) then {
    _unit setVariable [QGVAR(throwEH), _unit addEventHandler ["FiredMan", {
        params ["_unit", "_weapon", "", "", "", "", "_projectile"];
        if (_weapon != "Throw") exitWith {};
        private _target = _unit getVariable [QGVAR(throwTarget), objNull];
        if (isNull _target || {isNull _projectile}) exitWith {};
        // A lob that lands near the target
        private _from = getPosASL _projectile;
        private _to = (getPosASL _target) vectorAdd [random 3 - 1.5, random 3 - 1.5, 1];
        private _time = 0.4 + (_from distance2D _to) / 18;
        private _velocity = (_to vectorDiff _from) vectorMultiply (1 / _time);
        _velocity set [2, (_velocity select 2) + 4.9 * _time];
        _projectile setVelocity _velocity;
        _unit setVariable [QGVAR(throwTarget), objNull];
    }]];
};

[{
    params ["_unit", "_muzzle"];
    _unit forceWeaponFire [_muzzle, _muzzle];
}, [_unit, _muzzle], 0.3] call CBA_fnc_waitAndExecute;

// Look away again, and drop anything not thrown
[{
    params ["_unit", "_magazine"];
    if (!alive _unit) exitWith {};
    _unit doWatch objNull;
    _unit removeMagazines _magazine;
}, [_unit, _magazine], 4] call CBA_fnc_waitAndExecute;
