/*
 * Map point types.
 * area: 1 if the point is an area (beach, construction site), 0 for a spot (bench, parking space)
 * capacity: civilians a spot holds, areas use areaPerCiv (square metres per civilian) instead
 * ambient: 1 if roles may spawn at it (see CfgCivRoles pointTypes[]), 0 if used by other systems
 * rectangle: 1 if the default area is a rectangle
 * Capacity means something else for some types: speed is the limit in km/h, park is 1 (cars face the
 * point's direction) or 2 (either way).
 */
class CfgCivPointTypes {
    class Base {
        displayName = "";
        description = "";
        area = 0;
        size[] = {5, 5};
        capacity = 1;
        areaPerCiv = 0;
        rectangle = 0;
        ambient = 1;
        color[] = {1, 1, 1, 1};
        icon = "\a3\ui_f\data\map\markers\military\dot_ca.paa";
    };
    class home: Base {
        displayName = "Home";
        description = "Marks a building as residential. If a map has any home points, only marked buildings are used as homes.";
        capacity = 0;
        ambient = 0;
        color[] = {0.2, 0.8, 0.2, 1};
        icon = QPATHTOF(ui\icon_home_ca.paa);
    };
    class work: Base {
        displayName = "Workplace";
        description = "Offices, workshops and other places people work.";
        capacity = 3;
        color[] = {0.2, 0.4, 1, 1};
        icon = QPATHTOF(ui\icon_work_ca.paa);
    };
    class construction: Base {
        displayName = "Construction Site";
        description = "Area where construction workers work.";
        area = 1;
        size[] = {25, 25};
        areaPerCiv = 150;
        color[] = {1, 0.6, 0, 1};
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\repair_ca.paa";
    };
    class farm: Base {
        displayName = "Farm";
        description = "Fields and yards where farmers work.";
        area = 1;
        size[] = {60, 60};
        areaPerCiv = 1500;
        color[] = {0.6, 0.8, 0.2, 1};
        icon = QPATHTOF(ui\icon_farm_ca.paa);
    };
    class fish: Base {
        displayName = "Fishing Spot";
        description = "Where fishermen stand, the direction faces the water.";
        capacity = 2;
        color[] = {0, 0.7, 0.9, 1};
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\boat_ca.paa";
    };
    class beach: Base {
        displayName = "Beach";
        description = "Area where people sunbathe and swim, the direction faces the water.";
        area = 1;
        size[] = {50, 20};
        areaPerCiv = 200;
        color[] = {1, 0.9, 0.4, 1};
        icon = QPATHTOF(ui\icon_beach_ca.paa);
    };
    class eat: Base {
        displayName = "Restaurant / Cafe";
        description = "Where people eat and drink.";
        capacity = 4;
        color[] = {0.9, 0.4, 0.4, 1};
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\use_ca.paa";
    };
    class shop: Base {
        displayName = "Shop / Market";
        description = "Shops, market stalls, kiosks.";
        capacity = 3;
        color[] = {0.8, 0.3, 0.8, 1};
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\box_ca.paa";
    };
    class meet: Base {
        displayName = "Meeting Place";
        description = "Squares, fountains and corners where people gather and chat.";
        capacity = 4;
        color[] = {0.4, 0.9, 0.9, 1};
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\meet_ca.paa";
    };
    class relax: Base {
        displayName = "Relax Spot";
        description = "Benches, parks and viewpoints where people sit.";
        capacity = 2;
        color[] = {0.5, 1, 0.5, 1};
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\wait_ca.paa";
    };
    class worship: Base {
        displayName = "Place of Worship";
        description = "Churches, mosques and temples.";
        capacity = 6;
        color[] = {1, 1, 1, 1};
        icon = QPATHTOF(ui\icon_worship_ca.paa);
    };
    class protest: Base {
        displayName = "Protest Site";
        description = "Where crowds gather when a protest is started. Direction faces the protest's target.";
        area = 1;
        size[] = {30, 30};
        areaPerCiv = 20;
        ambient = 0;
        color[] = {1, 0.2, 0.2, 1};
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\attack_ca.paa";
    };
    class park: Base {
        displayName = "Parking Spot";
        description = "A parking space. The rectangle is the space, the direction is the way the car faces.";
        area = 1;
        size[] = {1.4, 2.8};
        rectangle = 1;
        capacity = 1;
        ambient = 0;
        color[] = {0.7, 0.7, 0.7, 1};
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\car_ca.paa";
    };
    class exclude: Base {
        displayName = "No Civilians";
        description = "Civilians never spawn or walk here on this map (military bases, closed areas).";
        area = 1;
        size[] = {100, 100};
        ambient = 0;
        color[] = {1, 0, 0, 1};
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\danger_ca.paa";
    };
    class speed: Base {
        displayName = "Speed Limit Zone";
        description = "Civilian vehicles drive at most 'Capacity' km/h inside this area.";
        area = 1;
        size[] = {150, 150};
        capacity = 40;
        ambient = 0;
        color[] = {1, 1, 0, 1};
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\car_ca.paa";
    };
    class danger: Base {
        displayName = "Danger Zone";
        description = "Emergency services will not enter this area, civilian traffic avoids it.";
        area = 1;
        size[] = {200, 200};
        ambient = 0;
        color[] = {0.8, 0, 0.4, 1};
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\danger_ca.paa";
    };
    class station_ems: Base {
        displayName = "Station - EMS";
        description = "Ambulances respond from here. Direction is the vehicle's spawn direction.";
        ambient = 0;
        color[] = {1, 1, 1, 1};
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\heal_ca.paa";
    };
    class station_fire: Base {
        displayName = "Station - Fire";
        description = "Fire trucks respond from here. Direction is the vehicle's spawn direction.";
        ambient = 0;
        color[] = {1, 0.3, 0, 1};
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\destroy_ca.paa";
    };
    class station_police: Base {
        displayName = "Station - Police";
        description = "Police respond from here. Direction is the vehicle's spawn direction.";
        ambient = 0;
        color[] = {0.2, 0.3, 1, 1};
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\defend_ca.paa";
    };
    class interest: Base {
        displayName = "Point of Interest";
        description = "Something civilians come to look at (a wreck, a gathering, a market day).";
        area = 1;
        size[] = {15, 15};
        areaPerCiv = 10;
        ambient = 0;
        color[] = {0.6, 0.4, 1, 1};
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\search_ca.paa";
    };
};
