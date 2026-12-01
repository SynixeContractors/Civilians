#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Eden: runs automatic detection and places point modules for review.
 * Generated modules go in the auto-generated layer. Types that already have hand placed
 * modules nearby are skipped.
 *
 * Arguments:
 * 0: Center <ARRAY>
 * 1: Radius <NUMBER>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params [["_center", [0, 0, 0], [[]]], ["_radius", 1500, [0]]];

[_center, _radius] spawn {
    params ["_center", "_radius"];
    private _min = CELL_KEY(_center vectorDiff [ARR_3(_radius,_radius,0)]);
    private _max = CELL_KEY(_center vectorAdd [ARR_3(_radius,_radius,0)]);
    _min = _min apply { _x max 0 };
    private _limit = floor (worldSize / GRID_SIZE);
    _max = _max apply { _x min _limit };

    private _existing = (all3DENEntities select 3) select { _x isKindOf QGVAR(pointBase) };
    private _total = ((_max select 0) - (_min select 0) + 1) * ((_max select 1) - (_min select 1) + 1);
    private _done = 0;
    private _created = 0;
    private _found = [];

    startLoadingScreen ["Detecting civilian map points"];
    for "_x" from (_min select 0) to (_max select 0) do {
        for "_y" from (_min select 1) to (_max select 1) do {
            _found append ([[_x, _y]] call FUNC(detectCell));
            _done = _done + 1;
            progressLoadingScreen (_done / _total);
        };
    };
    endLoadingScreen;

    collect3DENHistory {
        private _layer = [true] call FUNC(edenAutoLayer);
        {
            _x params ["_type", "_pos", "_dir", "_area", "_capacity"];
            private _class = format ["%1_point_%2", QUOTE(ADDON), _type];
            if ((_existing findIf { typeOf _x == _class && {(getPosATL _x) distance2D _pos < 15} }) == -1) then {
                private _entity = create3DENEntity ["Logic", _class, _pos, true];
                _entity set3DENAttribute ["rotation", [0, 0, _dir]];
                if (_area isNotEqualTo []) then {
                    _area params ["_a", "_b", "_angle", "_rect"];
                    _entity set3DENAttribute ["size3", [_a, _b, -1]];
                    _entity set3DENAttribute ["isRectangle", _rect];
                    _entity set3DENAttribute ["rotation", [0, 0, _angle]];
                };
                _entity set3DENLayer _layer;
                _created = _created + 1;
            };
        } forEach _found;
    };

    [format ["Generated %1 civilian map points from %2 cells. Review them before exporting.", _created, _total], 0, 8] call BIS_fnc_3DENNotification;
};
