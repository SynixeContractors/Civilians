#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Weighted random selection that tolerates empty input and zero weights.
 *
 * Arguments:
 * 0: Items <ARRAY>
 * 1: Weights <ARRAY>
 *
 * Return Value:
 * Selected item, or nil <ANY>
 *
 * Public: No
 */

params [["_items", [], [[]]], ["_weights", [], [[]]]];

if (_items isEqualTo [] || {(_weights findIf {_x > 0}) == -1}) exitWith { nil };
_items selectRandomWeighted _weights
