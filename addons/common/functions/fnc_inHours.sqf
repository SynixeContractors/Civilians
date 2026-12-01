#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns whether a time of day is inside an hour window. Windows may wrap midnight.
 *
 * Arguments:
 * 0: Window [start, end] <ARRAY>
 * 1: Time of day (default: dayTime) <NUMBER>
 * 2: Offset applied to the window, in hours (default: 0) <NUMBER>
 *
 * Return Value:
 * Inside <BOOL>
 *
 * Public: Yes
 */

params [["_hours", [0, 24], [[]]], ["_time", dayTime, [0]], ["_offset", 0, [0]]];
_hours params [["_start", 0], ["_end", 24]];

if (_end - _start >= 24) exitWith { true };
_start = (_start + _offset + 24) % 24;
_end = (_end + _offset + 24) % 24;

if (_start <= _end) then {
    _time >= _start && {_time < _end}
} else {
    _time >= _start || {_time < _end}
}
