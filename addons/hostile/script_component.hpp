#define COMPONENT hostile
#define COMPONENT_BEAUTIFIED Hostile
#include "..\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_HOSTILE
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_HOSTILE
    #define DEBUG_SETTINGS DEBUG_SETTINGS_HOSTILE
#endif

#include "..\main\script_macros.hpp"

#define SIDE_OF(idx) ([east, west, independent] select (idx))

// Protest record layout
#define PROTEST_ID 0
#define PROTEST_POS 1
#define PROTEST_RADIUS 2
#define PROTEST_SIZE 3
#define PROTEST_INTENSITY 4
#define PROTEST_END 5
#define PROTEST_DIR 6
#define PROTEST_STATE 7
