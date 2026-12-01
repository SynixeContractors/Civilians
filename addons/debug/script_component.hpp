#define COMPONENT debug
#define COMPONENT_BEAUTIFIED Debug
#include "..\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_DEBUG
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_DEBUG
    #define DEBUG_SETTINGS DEBUG_SETTINGS_DEBUG
#endif

#include "..\main\script_macros.hpp"
