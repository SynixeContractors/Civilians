#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Adds code that decides flags for new civilians (e.g. informant). Server only.
 * The code receives [slot] and returns an array of [key, value] pairs.
 * Flags end up in the civilian's brain state ("flags") and in synixe_civs_flags.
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
GVAR(flagProviders) pushBack _code;
