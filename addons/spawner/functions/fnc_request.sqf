#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Sends a validated slot to a civilian owner to be spawned. Server only.
 *
 * Arguments:
 * 0: Slot <HASHMAP>
 *
 * Return Value:
 * Sent <BOOL>
 *
 * Public: No
 */

params ["_slot"];

private _owner = call FUNC(selectOwner);
if (_owner == -1) exitWith { false };

private _flags = [];
{ _flags append ([_slot] call _x) } forEach GVAR(flagProviders);

private _role = [_slot get "role"] call EFUNC(common,getRole);
private _companion = GVAR(companions) && {random 1 < (_role get "companionChance")} && {!(_slot get "indoor")};

private _id = GVAR(nextRequest);
GVAR(nextRequest) = _id + 1;
GVAR(pending) set [_id, [CBA_missionTime, _slot get "pos", _slot getOrDefault ["areaId", ""], _slot get "anchor"]];

private _home = _slot get "home";
if (!isNull _home) then { _home setVariable [QGVAR(residents), (_home getVariable [QGVAR(residents), 0]) + 1] };

[QGVAR(spawn), ["civ", [
    _id,
    _slot get "role",
    _slot get "pos",
    _slot get "dir",
    _slot get "anchor",
    _home,
    _flags,
    _companion,
    _slot getOrDefault ["areaId", ""],
    _slot getOrDefault ["activity", ""]
]], _owner] call CBA_fnc_ownerEvent;
true
