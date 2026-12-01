#define COMPONENT maps
#define COMPONENT_BEAUTIFIED Maps
#include "..\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_MAPS
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_MAPS
    #define DEBUG_SETTINGS DEBUG_SETTINGS_MAPS
#endif

#include "..\main\script_macros.hpp"

// Point record layout
#define POINT_TYPE 0
#define POINT_POS 1
#define POINT_DIR 2
#define POINT_AREA 3
#define POINT_CAPACITY 4
#define POINT_SOURCE 5
