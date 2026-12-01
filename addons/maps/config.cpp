#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = COMPONENT_NAME;
        units[] = {QGVAR(point_home), QGVAR(point_work), QGVAR(point_construction), QGVAR(point_farm), QGVAR(point_fish), QGVAR(point_beach), QGVAR(point_eat), QGVAR(point_shop), QGVAR(point_meet), QGVAR(point_relax), QGVAR(point_worship), QGVAR(point_protest), QGVAR(point_park), QGVAR(point_exclude), QGVAR(point_speed), QGVAR(point_danger), QGVAR(point_station_ems), QGVAR(point_station_fire), QGVAR(point_station_police), QGVAR(point_interest)};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {"synixe_civs_areas", "3DEN"};
        author = "Synixe Contractors";
        VERSION_CONFIG;
    };
};

#include "CfgEventHandlers.hpp"
#include "CfgCivPointTypes.hpp"
#include "CfgCivBuildings.hpp"
#include "CfgCivMaps.hpp"
#include "CfgVehicles.hpp"
#include "Display3DEN.hpp"
