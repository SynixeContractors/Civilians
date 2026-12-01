#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the area a civilian works in, from its anchor (area or area point).
 *
 * Arguments:
 * 0: State <HASHMAP>
 *
 * Return Value:
 * [type, area [center, a, b, angle, rect], point id] or [] <ARRAY>
 *
 * Public: No
 */

params ["_state"];

(_state get "anchor") params [["_type", "pos"], ["_data", []]];
switch (_type) do {
    case "area": { ["", _data, ""] };
    case "point": {
        private _point = [_data] call EFUNC(maps,getPoint);
        if (_point isEqualTo []) exitWith { [] };
        _point params ["_ptype", "_pos", "_dir", "_area"];
        if (_area isEqualTo []) then {
            [_ptype, [_pos, 4, 4, _dir, false], _data]
        } else {
            _area params ["_a", "_b", "_angle", "_rect"];
            [_ptype, [_pos, _a, _b, _angle, _rect], _data]
        }
    };
    default { [] };
}
