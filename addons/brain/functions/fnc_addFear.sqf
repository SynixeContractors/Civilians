#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Frightens a civilian. Fear above the panic threshold causes panic, above 40%
 * of it the civilian becomes wary. Can be called anywhere.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Amount (0.1 distant shot, 0.5 close shot, 1 being hit) <NUMBER>
 * 2: Source position (default: unit position) <ARRAY>
 * 3: Kind: "gunfire", "explosion", "hit", "death", "other" (default: "other") <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_civ, 0.7, getPosATL player] call synixe_civs_brain_fnc_addFear
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]], ["_amount", 0, [0]], ["_source", [], [[]]], ["_kind", "other", [""]]];

if (!local _unit) exitWith {
    [QGVAR(addFear), _this, _unit] call CBA_fnc_targetEvent;
};

private _state = [_unit] call FUNC(getState);
if (_state isEqualTo createHashMap) exitWith {};
if (_source isEqualTo []) then { _source = getPosATL _unit };

// Report violence to the population model, at most every 5 seconds per cell
if (_kind in ["gunfire", "explosion"]) then {
    private _key = CELL_KEY(_source);
    if (CBA_missionTime > (GVAR(heatReports) getOrDefault [_key, -10]) + 5) then {
        GVAR(heatReports) set [_key, CBA_missionTime];
        private _heat = [EGVAR(population,heatGunfire), EGVAR(population,heatExplosion)] select (_kind == "explosion");
        [_source, _heat, 0] call EFUNC(population,addHeat);
    };
};

private _fear = ((_state get "fear") + _amount * (1 - (_state get "bravery") * 0.7)) min 1.5;
_state set ["fear", _fear];
_state set ["fearTime", CBA_missionTime];
_state set ["threatPos", _source];
// Wake up now, a civilian waiting out a long delay must react to gunfire straight away
_state set ["next", CBA_missionTime];

switch (true) do {
    case (_fear >= GVAR(panicThreshold)): {
        [_unit, "panic", [_source]] call FUNC(react);
    };
    case (_fear >= GVAR(panicThreshold) * 0.4): {
        [_unit, "wary", [_source]] call FUNC(react);
    };
};
