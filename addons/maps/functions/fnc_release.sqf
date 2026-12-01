#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Releases a point slot claimed with synixe_civs_maps_fnc_claim.
 *
 * Arguments:
 * 0: Point id <STRING>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params [["_id", "", [""]]];

private _count = (GVAR(claims) getOrDefault [_id, 0]) - 1;
if (_count <= 0) then {
    GVAR(claims) deleteAt _id;
} else {
    GVAR(claims) set [_id, _count];
};
