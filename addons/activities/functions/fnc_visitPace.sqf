#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Sets when a visiting civilian next moves or changes pose: often when
 * players are around to see it, rarely when nobody is.
 *
 * Arguments:
 * 0: Activity data <HASHMAP>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_data"];

private _busy = [_data get "center", 150] call EFUNC(common,playersNear);
_data set ["nextAt", CBA_missionTime + (if (_busy) then { random [10, 20, 40] } else { random [40, 90, 180] })];
