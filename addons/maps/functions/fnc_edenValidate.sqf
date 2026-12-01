#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Eden: checks map point modules for common mistakes and selects the bad ones.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _modules = (all3DENEntities select 3) select { _x isKindOf QGVAR(pointBase) };
private _bad = [];
private _reasons = createHashMap;
private _fnc_flag = {
    params ["_module", "_reason"];
    _bad pushBackUnique _module;
    _reasons set [_reason, (_reasons getOrDefault [_reason, 0]) + 1];
};

private _excludes = _modules select { getText (configOf _x >> QGVAR(type)) == "exclude" };
{
    private _module = _x;
    private _type = getText (configOf _x >> QGVAR(type));
    private _pos = getPosATL _x;
    if (surfaceIsWater _pos && {!(_type in ["fish", "beach", "exclude", "danger", "speed"])}) then {
        [_module, "in water"] call _fnc_flag;
    };
    if (_type == "home" && {isNull nearestBuilding _pos || {(nearestBuilding _pos) distance2D _pos > 15}}) then {
        [_module, "home without a building"] call _fnc_flag;
    };
    if (!(_type in ["exclude", "danger", "speed"]) && {(_excludes findIf { _x != _module && {_pos inArea [getPosATL _x, ((_x get3DENAttribute "size3") select 0) select 0, ((_x get3DENAttribute "size3") select 0) select 1, getDir _x, (_x get3DENAttribute "isRectangle") select 0]} }) != -1}) then {
        [_module, "inside a No Civilians area"] call _fnc_flag;
    };
    if ((_modules findIf { _x != _module && {typeOf _x == typeOf _module} && {(getPosATL _x) distance2D _pos < 1} }) != -1) then {
        [_module, "duplicate"] call _fnc_flag;
    };
} forEach _modules;

if (_bad isEqualTo []) exitWith {
    [format ["All %1 civilian map points look fine", count _modules], 0] call BIS_fnc_3DENNotification;
};

set3DENSelected _bad;
private _summary = (keys _reasons) apply { format ["%1 %2", _reasons get _x, _x] };
[format ["%1 points need attention (selected): %2", count _bad, _summary joinString ", "], 1, 10] call BIS_fnc_3DENNotification;
