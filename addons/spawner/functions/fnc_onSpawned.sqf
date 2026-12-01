#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Server: registers civilians an owner spawned.
 *
 * Arguments:
 * 0: Units <ARRAY>
 * 1: Request id (-1 for adopted units) <NUMBER>
 * 2: Role <STRING>
 * 3: Anchor <ARRAY>
 * 4: Home <OBJECT>
 * 5: Area id <STRING>
 * 6: Flags <ARRAY>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_units", "_id", "_role", "_anchor", "_home", "_areaId", "_flags"];

GVAR(pending) deleteAt _id;
{
    private _unit = _x;
    // Companions share the home without claiming another bed
    private _recordHome = [objNull, _home] select (_forEachIndex == 0);
    GVAR(registry) pushBack [_unit, _recordHome, _areaId, _role, _anchor, _flags];

    // Take over civilians whose headless client disconnects
    _unit addEventHandler ["Local", {
        params ["_unit", "_isLocal"];
        if (!_isLocal || {!alive _unit}) exitWith {};
        private _idx = GVAR(registry) findIf { (_x select REC_UNIT) == _unit };
        if (_idx == -1) exitWith {};
        private _record = GVAR(registry) select _idx;
        WARNING_1("Adopting %1 after a locality change",_unit);
        [_unit, _record select REC_ROLE, _record select REC_ANCHOR, _record select REC_FLAGS, _record select REC_HOME] call EFUNC(brain,adopt);
    }];

    [QEVENT(civSpawned), [_unit, _role]] call CBA_fnc_globalEvent;
} forEach _units;
