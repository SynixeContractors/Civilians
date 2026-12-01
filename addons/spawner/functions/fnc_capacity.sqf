#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns how many ambient civilians a cell should hold right now. Server only.
 *
 * Arguments:
 * 0: Cell key <ARRAY>
 *
 * Return Value:
 * Capacity <NUMBER>
 *
 * Public: No
 */

params ["_key"];

private _cached = GVAR(capCache) get _key;
if (!isNil "_cached" && {CBA_missionTime - (_cached select 0) < 20}) exitWith { _cached select 1 };

private _cell = [_key] call EFUNC(maps,getCell);
private _center = CELL_CENTER(_key);
private _density = EGVAR(main,density) * ([_center] call EFUNC(areas,densityAt)) * ([_center] call EFUNC(population,densityFactor));

private _capacity = 0;
if (_density > 0) then {
    private _urban = _cell get "urban";
    private _fnc_roleOk = {
        private _u = _this get "urban";
        _u < 0 || {(_u == 0 && {_urban == 0}) || {_u > 0 && {_urban >= _u}}}
    };

    // Residents
    private _homeRoles = (["home"] call EFUNC(common,getRoles)) select { _x call _fnc_roleOk };
    private _homeWeight = 0;
    { _homeWeight = _homeWeight max (([_x] call EFUNC(common,roleAvailability)) * (_x get "density")) } forEach _homeRoles;
    _capacity = count (_cell get "homes") * GVAR(perHome) * (_homeWeight max 0.25);

    // Workers and visitors at ambient points in the cell
    private _pointRoles = (["point"] call EFUNC(common,getRoles)) select { _x call _fnc_roleOk };
    {
        private _point = [_x] call EFUNC(maps,getPoint);
        if (_point isNotEqualTo [] && {CELL_KEY(_point select 1) isEqualTo _key}) then {
            private _type = _point select 0;
            private _best = 0;
            {
                if (_type in (_x get "pointTypes")) then {
                    _best = _best max (([_x] call EFUNC(common,roleAvailability)) * (_x get "density"));
                };
            } forEach _pointRoles;
            _capacity = _capacity + (_point select 4) * _best;
        };
    } forEach (EGVAR(maps,byCell) getOrDefault [_key, []]);
};

_capacity = _capacity * _density;
GVAR(capCache) set [_key, [CBA_missionTime, _capacity]];
_capacity
