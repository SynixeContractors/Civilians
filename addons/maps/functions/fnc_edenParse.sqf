#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Reads the point lines of an export (or a hand edited copy of one) into records.
 * Lines that are not of the form {"type", x, y, z, dir, a, b, angle, rect, capacity} are ignored.
 *
 * Arguments:
 * 0: Export text <STRING>
 *
 * Return Value:
 * Records [type, x, y, z, dir, a, b, angle, rect, capacity] <ARRAY>
 *
 * Public: No
 */

params [["_text", "", [""]]];

private _records = [];
{
    private _line = [_x] call CBA_fnc_trim;
    // Tolerate trailing commas and carriage returns from the clipboard
    while {_line != "" && {(_line select [count _line - 1, 1]) in [",", toString [13], " "]}} do {
        _line = _line select [0, count _line - 1];
    };
    if ((_line select [0, 2]) == "{""" && {(_line select [count _line - 1, 1]) == "}"}) then {
        private _fields = ((_line select [1, count _line - 2]) splitString ",") apply { [_x] call CBA_fnc_trim };
        if (count _fields >= 10) then {
            private _type = (_fields select 0) select [1, count (_fields select 0) - 2];
            private _numbers = (_fields select [1, 9]) apply { parseNumber _x };
            _records pushBack ([toLower _type] + _numbers);
        };
    };
} forEach (_text splitString toString [10]);

_records
