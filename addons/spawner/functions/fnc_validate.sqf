#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Checks a spawn slot: not excluded, not near or visible to players, filters pass. Server only.
 *
 * Arguments:
 * 0: Slot <HASHMAP>
 * 1: Players <ARRAY>
 *
 * Return Value:
 * Valid <BOOL>
 *
 * Public: No
 */

params ["_slot", "_players"];

private _pos = _slot get "pos";
if ([_pos] call EFUNC(areas,isExcluded)) exitWith { false };

private _indoor = _slot get "indoor";
private _dist = [_pos, _players] call EFUNC(common,distanceToPlayers);
if (_dist < ([GVAR(spawnMin), GVAR(spawnMin) * 0.35] select _indoor)) exitWith { false };

private _posASL = AGLToASL _pos;
if ((!_indoor || {_dist < 150}) && {[_posASL, _players, 1500] call EFUNC(common,isVisible)}) exitWith { false };

(GVAR(filters) findIf { !([_slot] call _x) }) == -1
