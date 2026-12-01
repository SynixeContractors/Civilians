#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns whether a person can plausibly walk from one position to another without
 * crossing water (so no walking to another island). Samples the straight line
 * every 8 m. Approximate: BIS calculatePath only returns the first segment of a
 * route and reports asynchronously, so it cannot answer this synchronously.
 *
 * Arguments:
 * 0: From <ARRAY>
 * 1: To <ARRAY>
 *
 * Return Value:
 * Reachable <BOOL>
 *
 * Public: Yes
 */

params [["_from", [0, 0, 0], [[]]], ["_to", [0, 0, 0], [[]]]];

if (surfaceIsWater _from || {surfaceIsWater _to}) exitWith { false };

private _steps = ceil ((_from distance2D _to) / 8) max 1;
private _reachable = true;
for "_i" from 1 to (_steps - 1) do {
    private _p = _from vectorAdd ((_to vectorDiff _from) vectorMultiply (_i / _steps));
    if (surfaceIsWater _p) exitWith { _reachable = false };
};
_reachable
