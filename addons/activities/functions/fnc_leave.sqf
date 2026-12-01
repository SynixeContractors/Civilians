#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activity: walk away from the players and disappear once out of sight.
 * Used at the end of a shift, after being scared or sent away.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Mode <STRING>
 *
 * Return Value:
 * Delay / can <NUMBER|BOOL>
 *
 * Public: No
 */

params ["_state", "_mode"];

private _unit = _state get "unit";

private _fnc_target = {
    private _players = call EFUNC(common,players);
    private _dir = random 360;
    if (_players isNotEqualTo []) then {
        private _nearest = _players select 0;
        { if ((_x distance2D _unit) < (_nearest distance2D _unit)) then { _nearest = _x } } forEach _players;
        _dir = (_nearest getDir _unit) + random [-50, 0, 50];
    };
    private _pos = [];
    for "_i" from 1 to 6 do {
        private _try = _unit getPos [150 + random 200, _dir + (_i - 1) * 25 * (-1) ^ _i];
        if (!surfaceIsWater _try && {!([_try] call EFUNC(areas,isExcluded))}) exitWith { _pos = _try };
    };
    if (_pos isEqualTo []) then { _pos = _unit getPos [150, _dir] };
    [_state, _pos, "walk"] call EFUNC(brain,move);
};

switch (_mode) do {
    case "can": { isNull objectParent _unit };
    case "start": {
        call _fnc_target;
        5
    };
    case "tick": {
        private _players = call EFUNC(common,players);
        private _far = ([_unit, _players] call EFUNC(common,distanceToPlayers)) > EGVAR(spawner,leaveDistance);
        if (_far && {!([getPosASL _unit, _players, 1500, _unit] call EFUNC(common,isVisible))}) exitWith {
            INFO_1("%1 left the area",_unit);
            deleteVehicle _unit;
            -1
        };
        if ([_state, 4, 200] call EFUNC(brain,arrived)) then { call _fnc_target };
        5
    };
    case "end": {
        _unit forceWalk false;
    };
};
