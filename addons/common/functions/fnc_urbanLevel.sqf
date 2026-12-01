#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns how urban a position is: 0 rural, 1 village, 2 city.
 *
 * Arguments:
 * 0: Position <ARRAY>
 *
 * Return Value:
 * Level <NUMBER>
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]]];

if (isNil QGVAR(towns)) then {
    private _half = worldSize / 2;
    GVAR(towns) = (nearestLocations [[_half, _half], ["NameCityCapital", "NameCity", "NameVillage"], worldSize]) apply {
        private _level = [2, 1] select (type _x == "NameVillage");
        private _radius = ((selectMax size _x) * 1.5) max ([350, 200] select (_level == 1));
        [locationPosition _x, _radius, _level]
    };
};

private _level = 0;
{
    _x params ["_center", "_radius", "_townLevel"];
    if (_townLevel > _level && {(_pos distance2D _center) < _radius}) then { _level = _townLevel };
} forEach GVAR(towns);
_level
