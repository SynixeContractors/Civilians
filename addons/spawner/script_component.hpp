#define COMPONENT spawner
#define COMPONENT_BEAUTIFIED Spawner
#include "..\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_SPAWNER
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_SPAWNER
    #define DEBUG_SETTINGS DEBUG_SETTINGS_SPAWNER
#endif

#include "..\main\script_macros.hpp"

// Registry record layout (server)
#define REC_UNIT 0
#define REC_HOME 1
#define REC_AREA 2
#define REC_ROLE 3
#define REC_ANCHOR 4
#define REC_FLAGS 5
