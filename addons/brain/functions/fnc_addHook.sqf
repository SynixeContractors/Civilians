#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Adds code that runs every time a local civilian thinks, before reactions and
 * activities. Receives [state]. Keep it cheap.
 *
 * Arguments:
 * 0: Code <CODE>
 *
 * Return Value:
 * None
 *
 * Public: Yes
 */

params [["_code", {}, [{}]]];
GVAR(hooks) pushBack _code;
