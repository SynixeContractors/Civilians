#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns whether a civilian reached (or gave up on) its move target.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Distance that counts as arrived (default: 2.5) <NUMBER>
 * 2: Give up after seconds (default: 180) <NUMBER>
 *
 * Return Value:
 * Arrived <BOOL>
 *
 * Public: No
 */

params ["_state", ["_distance", 2.5, [0]], ["_timeout", 180, [0]]];

private _unit = _state get "unit";
private _target = _state getOrDefault ["moveTarget", getPosATL _unit];
private _elapsed = CBA_missionTime - (_state getOrDefault ["moveStart", 0]);

(_unit distance2D _target) < _distance
|| {_elapsed > _timeout}
|| {_elapsed > 4 && {unitReady _unit} && {speed _unit < 0.5}}
