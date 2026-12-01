#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activity: stroll around nearby. Sets a route of several stops and lets the AI walk
 * it with pauses at each stop, so the brain only checks in every few seconds instead
 * of steering every step. Stops are reachable on foot and prefer roads and paths.
 * Waypoints are only used while this activity runs, the AI is switched back off after.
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
private _group = group _unit;
private _data = _state get "actData";

switch (_mode) do {
    case "can": { isNull objectParent _unit };
    case "start": {
        private _area = ([_state] call FUNC(anchorArea)) param [1, []];
        private _origin = [_state] call FUNC(anchorPos);
        if ((_unit distance2D _origin) > 300) then { _origin = getPosATL _unit };

        // Chain of reachable stops, each one starting from the last
        private _stops = [];
        private _from = getPosATL _unit;
        private _onRoads = random 1 < 0.6;
        for "_i" from 1 to (3 + floor random 3) do {
            private _pos = [_from, 40, 200, _area, _onRoads] call FUNC(randomNear);
            if (_pos isNotEqualTo []) then {
                _stops pushBack _pos;
                _from = _pos;
            };
        };
        if (_stops isEqualTo []) exitWith { -1 };

        [_group] call CBA_fnc_clearWaypoints;
        // The AI only follows waypoints with its movement FSM on, setupUnit switches it off
        _unit enableAI "FSM";
        _unit enableAI "MOVE";
        _unit enableAI "PATH";
        _unit forceWalk true;
        _group setBehaviour "CARELESS";
        _group setSpeedMode "LIMITED";

        {
            private _wp = _group addWaypoint [_x, 2];
            _wp setWaypointType "MOVE";
            _wp setWaypointCompletionRadius 3;
            // Pause at each stop, looking about
            _wp setWaypointTimeout [3, 10, 30];
        } forEach _stops;
        // Waypoint 0 is where the group spawned, start on the first stop
        _group setCurrentWaypoint [_group, 1];

        _data set ["until", CBA_missionTime + 240 + 60 * count _stops];
        8
    };
    case "tick": {
        // Route finished, or the activity ran too long (stuck): done
        if (CBA_missionTime > (_data get "until")) exitWith { -1 };
        if (currentWaypoint _group >= count waypoints _group) exitWith { -1 };
        // Cleared by something else (a reaction, a command): nothing left to walk
        if (waypoints _group isEqualTo []) exitWith { -1 };
        8
    };
    case "end": {
        [_group] call CBA_fnc_clearWaypoints;
        _unit forceWalk false;
        // Back to the calm civilian default: no autonomous walking outside of routes
        _unit disableAI "FSM";
    };
};
