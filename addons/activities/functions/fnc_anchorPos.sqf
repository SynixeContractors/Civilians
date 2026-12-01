#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the position a civilian's life centres on (home, workplace, area).
 *
 * Arguments:
 * 0: State <HASHMAP>
 *
 * Return Value:
 * Position ATL <ARRAY>
 *
 * Public: No
 */

params ["_state"];

(_state get "anchor") params [["_type", "pos"], ["_data", []]];
switch (_type) do {
    case "home": { if (isNull _data) then { getPosATL (_state get "unit") } else { getPosATL _data } };
    case "point": {
        private _point = [_data] call EFUNC(maps,getPoint);
        if (_point isEqualTo []) then { getPosATL (_state get "unit") } else { _point select 1 }
    };
    case "area": { +(_data select 0) };
    default { if (_data isEqualTo []) then { getPosATL (_state get "unit") } else { _data } };
}
