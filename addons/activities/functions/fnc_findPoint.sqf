#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Finds and claims a free point of the given types near a civilian.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Types <ARRAY>
 * 2: Radius (default: 400) <NUMBER>
 *
 * Return Value:
 * Point id, "" if none <STRING>
 *
 * Public: No
 */

params ["_state", "_types", ["_radius", 400]];

private _unit = _state get "unit";
private _ids = [getPosATL _unit, _radius, _types, true] call EFUNC(maps,pointsNear);
_ids = _ids select {
    !([([_x] call EFUNC(maps,getPoint)) select 1] call EFUNC(areas,isExcluded))
};
if (_ids isEqualTo []) exitWith { "" };

// Mostly nearby, sometimes further away
private _id = selectRandom (_ids select [0, 4]);
if !([_id] call EFUNC(maps,claim)) exitWith { "" };
((_state get "actData") getOrDefault ["claims", [], true]) pushBack _id;
_id
