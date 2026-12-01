#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns all ambient civilians. Server only.
 *
 * Arguments:
 * 0: Role filter, "" for all (default: "") <STRING>
 *
 * Return Value:
 * Units <ARRAY>
 *
 * Public: Yes
 */

params [["_role", "", [""]]];

(GVAR(registry) select {
    !isNull (_x select REC_UNIT) && {_role == "" || {(_x select REC_ROLE) == _role}}
}) apply { _x select REC_UNIT }
