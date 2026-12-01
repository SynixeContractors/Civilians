#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Eden: replaces every point module in the mission with the given records.
 * Undoable with Ctrl+Z as one step.
 *
 * Arguments:
 * 0: Records [type, x, y, z, dir, a, b, angle, rect, capacity] <ARRAY>
 *
 * Return Value:
 * Number of modules created <NUMBER>
 *
 * Public: No
 */

params [["_records", [], [[]]]];

private _created = 0;
private _unknown = [];

collect3DENHistory {
    delete3DENEntities ((all3DENEntities select 3) select { _x isKindOf QGVAR(pointBase) });

    {
        _x params ["_type", "_px", "_py", "_pz", "_dir", "_a", "_b", "_angle", "_rect", "_capacity"];
        private _class = format ["%1%2", QGVAR(point_), _type];
        if (isClass (configFile >> "CfgVehicles" >> _class)) then {
            private _entity = create3DENEntity ["Logic", _class, [_px, _py, _pz], true];
            _entity set3DENAttribute ["rotation", [0, 0, _dir]];
            if (_a > 0) then {
                _entity set3DENAttribute ["size3", [_a, _b, -1]];
                _entity set3DENAttribute ["isRectangle", _rect > 0];
            };
            _entity set3DENAttribute [QGVAR(point_capacity), _capacity];
            _created = _created + 1;
        } else {
            _unknown pushBackUnique _type;
        };
    } forEach _records;
};

if (_unknown isNotEqualTo []) then {
    WARNING_1("Skipped map points with unknown types: %1",_unknown);
};
_created
