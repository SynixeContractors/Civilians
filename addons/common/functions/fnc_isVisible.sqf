#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns whether any player has line of sight to a position.
 *
 * Arguments:
 * 0: Position ASL <ARRAY>
 * 1: Players (default: all players) <ARRAY>
 * 2: Max distance considered (default: 1000) <NUMBER>
 * 3: Object to ignore (default: objNull) <OBJECT>
 *
 * Return Value:
 * Visible <BOOL>
 *
 * Public: Yes
 */

params [["_posASL", [0, 0, 0], [[]]], ["_players", nil, [[]]], ["_maxDistance", 1000, [0]], ["_ignore", objNull, [objNull]]];

if (isNil "_players") then { _players = call FUNC(players) };
private _target = _posASL vectorAdd [0, 0, 1.2];

// Darkness hides a lot, players see much less far at night without NVGs
private _light = sunOrMoon max (moonIntensity * 0.4);
if (_light < 0.3) then { _maxDistance = _maxDistance * linearConversion [0, 0.3, _light, 0.3, 1, true] };

(_players findIf {
    private _eye = eyePos _x;
    (_eye distance _target) < _maxDistance
    && {([vehicle _x, "VIEW", _ignore] checkVisibility [_eye, _target]) > 0.05}
}) != -1
