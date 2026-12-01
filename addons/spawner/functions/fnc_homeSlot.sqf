#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Builds a spawn slot inside a building for a role. Server only.
 *
 * Arguments:
 * 0: Building <OBJECT>
 * 1: Role <HASHMAP>
 *
 * Return Value:
 * Slot <HASHMAP>, empty if the building is full <HASHMAP>
 *
 * Public: No
 */

params ["_house", "_role"];

private _positions = _house buildingPos -1;
private _capacity = (floor (count _positions / 4)) max 1 min 6;
if ((_house getVariable [QGVAR(residents), 0]) >= _capacity || {!alive _house}) exitWith { createHashMap };

private _pos = selectRandom _positions;
createHashMapFromArray [
    ["role", _role get "name"],
    ["pos", _pos],
    ["dir", random 360],
    ["anchor", ["home", _house]],
    ["home", _house],
    ["indoor", true],
    ["areaId", ""]
]
