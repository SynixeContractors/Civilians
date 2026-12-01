#include "\x\cba\addons\main\script_macros_common.hpp"

#ifdef DISABLE_COMPILE_CACHE
    #undef PREP
    #define PREP(fncName) DFUNC(fncName) = compile preprocessFileLineNumbers QPATHTOF(functions\DOUBLES(fnc,fncName).sqf)
#else
    #undef PREP
    #define PREP(fncName) [QPATHTOF(functions\DOUBLES(fnc,fncName).sqf), QFUNC(fncName)] call CBA_fnc_compileFunction
#endif

// Public (mission maker facing) names: synixe_civs_<name>
#define PVAR(var) DOUBLES(PREFIX,var)
#define QPVAR(var) QUOTE(PVAR(var))

// Public CBA events: synixe_civs_<name>
#define EVENT(var) DOUBLES(PREFIX,var)
#define QEVENT(var) QUOTE(EVENT(var))

#define SETTINGS_CATEGORY "Synixe - Civilians"

// Variables set on every managed civilian (global)
#define VAR_MANAGED QPVAR(managed)
#define VAR_ROLE QPVAR(role)
#define VAR_STATUS QPVAR(status)
#define VAR_FLAGS QPVAR(flags)

#define IS_MANAGED(unit) (unit getVariable [VAR_MANAGED, false])

// Machines that may own and simulate civilians
#define IS_CIV_HOST (isServer || {CBA_isHeadlessClient})

// Spatial grid shared by every component
#define GRID_SIZE 200
#define CELL_KEY(pos) [floor ((pos select 0) / GRID_SIZE), floor ((pos select 1) / GRID_SIZE)]
#define CELL_CENTER(key) [((key select 0) + 0.5) * GRID_SIZE, ((key select 1) + 0.5) * GRID_SIZE, 0]
#define CELL_AREA(key) [CELL_CENTER(key), GRID_SIZE / 2, GRID_SIZE / 2, 0, true]

// Reaction priorities (higher wins)
#define PRIO_CAPTIVE 100
#define PRIO_SURRENDER 90
#define PRIO_PANIC 80
#define PRIO_HOSTILE 75
#define PRIO_SHELTER 60
#define PRIO_GETDOWN 55
#define PRIO_STOP 50
#define PRIO_SENTAWAY 40
#define PRIO_AVOID 30
#define PRIO_WARY 20

// ACE3 reference macros
#define ACE_PREFIX ace

#define ACEGVAR(module,var)         TRIPLES(ACE_PREFIX,module,var)
#define QACEGVAR(module,var)        QUOTE(ACEGVAR(module,var))

#define ACEFUNC(module,function)    TRIPLES(DOUBLES(ACE_PREFIX,module),fnc,function)
#define QACEFUNC(module,function)   QUOTE(ACEFUNC(module,function))
