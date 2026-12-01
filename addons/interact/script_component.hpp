#define COMPONENT interact
#define COMPONENT_BEAUTIFIED Interact
#include "..\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_INTERACT
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_INTERACT
    #define DEBUG_SETTINGS DEBUG_SETTINGS_INTERACT
#endif

#include "..\main\script_macros.hpp"

// Managed civilians, plus civilian side players when mimikry hints are on
#define IS_CIV_TARGET(unit) (IS_MANAGED(unit) || {GVAR(mimikry) && {isPlayer unit} && {side group unit == civilian}})
