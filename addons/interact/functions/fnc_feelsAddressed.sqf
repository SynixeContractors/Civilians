#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns whether a civilian notices a player gesturing at them.
 *
 * Arguments:
 * 0: Player <OBJECT>
 * 1: Civilian <OBJECT>
 * 2: Max distance (default: 80) <NUMBER>
 *
 * Return Value:
 * Addressed <BOOL>
 *
 * Public: No
 */

params ["_player", "_civ", ["_maxDistance", 80]];

private _distance = _player distance _civ;
if (_distance > _maxDistance) exitWith { false };

// The player has to face them
private _toCiv = (getPosASL _civ) vectorDiff (getPosASL _player);
if (acos ((vectorDir _player) vectorCos [_toCiv select 0, _toCiv select 1, 0]) > ([25, 12] select (_distance > 25))) exitWith { false };

// And they have to be able to see the player
private _eye = eyePos _civ;
if (acos ((eyeDirection _civ) vectorCos ((eyePos _player) vectorDiff _eye)) > 80 && {_distance > 6}) exitWith { false };
([vehicle _civ, "VIEW", vehicle _player] checkVisibility [_eye, eyePos _player]) > 0.3
