#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns how much of the normal outdoor population remains at a position,
 * after heat and casualties. Server only.
 *
 * Arguments:
 * 0: Position <ARRAY>
 *
 * Return Value:
 * Factor 0..1 <NUMBER>
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]]];

private _heat = [_pos] call FUNC(getHeat);
private _heatFactor = 1 - GVAR(heatImpact) * 0.9 * ((_heat / GVAR(levelWarzone)) min 1);
private _casualtyFactor = (1 - GVAR(casualtyImpact) * ([_pos] call FUNC(getCasualties))) max 0.1;
_heatFactor * _casualtyFactor
