#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Registers a spawn kind handled by civilian owners (HCs/server).
 * The code receives the request data and must return the created units.
 *
 * Arguments:
 * 0: Kind <STRING>
 * 1: Code <CODE>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params [["_kind", "", [""]], ["_code", {}, [{}]]];
GVAR(kinds) set [_kind, _code];
