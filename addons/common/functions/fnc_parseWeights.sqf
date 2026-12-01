#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Parses a weighted list into a HashMap of lowercase name -> weight.
 * Accepts "A:1, B:0.5, C" strings, [["A", 1], ["B", 2]] or ["A", "B"] arrays.
 *
 * Arguments:
 * 0: Weights <STRING|ARRAY>
 *
 * Return Value:
 * Weights <HASHMAP>
 *
 * Example:
 * ["Construction:2, Resident"] call synixe_civs_common_fnc_parseWeights
 *
 * Public: Yes
 */

params [["_input", "", ["", []]]];

private _result = createHashMap;

if (_input isEqualType "") then {
    {
        private _parts = (_x splitString ":") apply { _x trim [" ", 0] };
        if (_parts isNotEqualTo [] && {(_parts select 0) != ""}) then {
            private _weight = if (count _parts > 1) then { parseNumber (_parts select 1) } else { 1 };
            _result set [toLower (_parts select 0), _weight];
        };
    } forEach (_input splitString ",;");
} else {
    {
        if (_x isEqualType "") then {
            _result set [toLower _x, 1];
        } else {
            _x params [["_name", "", [""]], ["_weight", 1, [0]]];
            if (_name != "") then { _result set [toLower _name, _weight] };
        };
    } forEach _input;
};

_result
