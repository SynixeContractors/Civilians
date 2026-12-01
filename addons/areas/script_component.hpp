#define COMPONENT areas
#define COMPONENT_BEAUTIFIED Areas
#include "..\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_AREAS
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_AREAS
    #define DEBUG_SETTINGS DEBUG_SETTINGS_AREAS
#endif

#include "..\main\script_macros.hpp"

// Area record layout
#define AREA_ID 0
#define AREA_TYPE 1
#define AREA_AREA 2
#define AREA_ROLES 3
#define AREA_COUNT 4
#define AREA_DENSITY 5
#define AREA_HOSTILE 6
