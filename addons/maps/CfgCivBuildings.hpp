/*
 * Building and object classification used for homes and automatic point detection.
 * Model keywords are matched against lowercase model file names so they also work
 * on terrains whose objects have no class.
 */
class CfgCivBuildings {
    // Never homes
    excludedClasses[] = {
        "Cargo_House_base_F", "Cargo_HQ_base_F", "Cargo_Patrol_base_F", "Cargo_Tower_base_F",
        "CargoPlatform_01_base_F", "Land_i_Barracks_V1_F", "Land_i_Barracks_V2_F", "Land_u_Barracks_V2_F",
        "Land_MilOffices_V1_F", "Land_Radar_F", "Land_dp_bigTank_F", "Land_dp_bigTank_old_F",
        "Land_Pier_F", "Land_Pier_small_F", "Land_NavigLight", "Land_LampHarbour_F", "Land_runway_edgelight"
    };
    excludedModels[] = {"cargo_", "barrack", "bunker", "miloffice", "mil_", "hangar", "radar", "pier", "lighthouse", "bigtank", "guardhouse", "watchtower", "airport_tower", "controltower", "wreck", "ruin"};

    // Automatic point detection: {point type, keywords...}
    detect[] = {
        {"construction", "scaffolding", "unfinished", "_wip", "wip_", "crane", "cinderblock", "concrete_mixer", "constructionsite", "pallets_stack"},
        {"fish", "pier", "jetty", "quay", "molo"},
        {"farm", "farm", "barn", "stable", "silo", "haystack", "cowshed", "kolchoz"},
        {"worship", "church", "chapel", "mosque", "temple", "kostel", "minaret"},
        {"eat", "cafe", "restaurant", "pub_", "bar_", "kitchen"},
        {"shop", "shop", "store", "market", "kiosk", "stall", "fuelstation", "fuel_station", "supermarket"},
        {"meet", "fountain", "statue", "monument", "playground"},
        {"relax", "bench", "lavicka"}
    };
    // Surface keywords that count as beach
    beachSurfaces[] = {"beach", "sand"};
};
