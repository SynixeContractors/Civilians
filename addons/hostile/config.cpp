#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = COMPONENT_NAME;
        units[] = {QGVAR(moduleProtest)};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {"synixe_civs_vehicles", "A3_Weapons_F"};
        author = "Synixe Contractors";
        VERSION_CONFIG;
    };
};

#include "CfgEventHandlers.hpp"
#include "CfgCivActivities.hpp"
#include "CfgCivReactions.hpp"
#include "CfgVehicles.hpp"
#include "CfgThrowables.hpp"
