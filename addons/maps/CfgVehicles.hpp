class CfgVehicles {
    class Logic;
    class Module_F: Logic {
        class AttributesBase {
            class Edit;
            class Combo;
            class ModuleDescription;
        };
        class ModuleDescription;
    };

    // Generated modules are put in the "Civilian points (auto-generated)" Eden layer
    class GVAR(pointBase): Module_F {
        scope = 1;
        displayName = "Civilian Map Point";
        category = QEGVAR(main,mapData);
        function = QFUNC(modulePoint);
        functionPriority = 0;
        isGlobal = 1;
        isTriggerActivated = 0;
        isDisposable = 0;
        is3DEN = 0;
        canSetArea = 0;
        canSetAreaShape = 0;
        canSetAreaHeight = 0;
        GVAR(type) = "";

        class Attributes: AttributesBase {
            class ModuleDescription: ModuleDescription {};
        };
    };

    class GVAR(point_home): GVAR(pointBase) {
        scope = 2;
        displayName = "Home";
        icon = QPATHTOF(ui\icon_home_ca.paa);
        canSetArea = 0;
        canSetAreaShape = 0;
        GVAR(type) = "home";
        class AttributeValues {
            size3[] = {5, 5, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Marks a building as residential. If a map has any home points, only marked buildings are used as homes. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_work): GVAR(pointBase) {
        scope = 2;
        displayName = "Workplace";
        icon = QPATHTOF(ui\icon_work_ca.paa);
        canSetArea = 0;
        canSetAreaShape = 0;
        GVAR(type) = "work";
        class AttributeValues {
            size3[] = {5, 5, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class Capacity: Edit {
                property = QGVAR(point_capacity);
                displayName = "People";
                tooltip = "How many civilians use this spot at the same time.";
                typeName = "NUMBER";
                defaultValue = 3;
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Offices, workshops and other places people work. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_construction): GVAR(pointBase) {
        scope = 2;
        displayName = "Construction Site";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\repair_ca.paa";
        canSetArea = 1;
        canSetAreaShape = 1;
        GVAR(type) = "construction";
        class AttributeValues {
            size3[] = {25, 25, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class Capacity: Edit {
                property = QGVAR(point_capacity);
                displayName = "Max people";
                tooltip = "Most civilians here at once. -1 works it out from the area size (one per 150 square metres).";
                typeName = "NUMBER";
                defaultValue = -1;
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Area where construction workers work. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_farm): GVAR(pointBase) {
        scope = 2;
        displayName = "Farm";
        icon = QPATHTOF(ui\icon_farm_ca.paa);
        canSetArea = 1;
        canSetAreaShape = 1;
        GVAR(type) = "farm";
        class AttributeValues {
            size3[] = {60, 60, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class Capacity: Edit {
                property = QGVAR(point_capacity);
                displayName = "Max people";
                tooltip = "Most civilians here at once. -1 works it out from the area size (one per 1500 square metres).";
                typeName = "NUMBER";
                defaultValue = -1;
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Fields and yards where farmers work. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_fish): GVAR(pointBase) {
        scope = 2;
        displayName = "Fishing Spot";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\boat_ca.paa";
        canSetArea = 0;
        canSetAreaShape = 0;
        GVAR(type) = "fish";
        class AttributeValues {
            size3[] = {5, 5, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class Capacity: Edit {
                property = QGVAR(point_capacity);
                displayName = "People";
                tooltip = "How many civilians use this spot at the same time.";
                typeName = "NUMBER";
                defaultValue = 2;
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Where fishermen stand, the direction faces the water. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_beach): GVAR(pointBase) {
        scope = 2;
        displayName = "Beach";
        icon = QPATHTOF(ui\icon_beach_ca.paa);
        canSetArea = 1;
        canSetAreaShape = 1;
        GVAR(type) = "beach";
        class AttributeValues {
            size3[] = {50, 20, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class Capacity: Edit {
                property = QGVAR(point_capacity);
                displayName = "Max people";
                tooltip = "Most civilians here at once. -1 works it out from the area size (one per 200 square metres).";
                typeName = "NUMBER";
                defaultValue = -1;
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Area where people sunbathe and swim, the direction faces the water. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_eat): GVAR(pointBase) {
        scope = 2;
        displayName = "Restaurant / Cafe";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\use_ca.paa";
        canSetArea = 0;
        canSetAreaShape = 0;
        GVAR(type) = "eat";
        class AttributeValues {
            size3[] = {5, 5, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class Capacity: Edit {
                property = QGVAR(point_capacity);
                displayName = "People";
                tooltip = "How many civilians use this spot at the same time.";
                typeName = "NUMBER";
                defaultValue = 4;
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Where people eat and drink. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_shop): GVAR(pointBase) {
        scope = 2;
        displayName = "Shop / Market";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\box_ca.paa";
        canSetArea = 0;
        canSetAreaShape = 0;
        GVAR(type) = "shop";
        class AttributeValues {
            size3[] = {5, 5, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class Capacity: Edit {
                property = QGVAR(point_capacity);
                displayName = "People";
                tooltip = "How many civilians use this spot at the same time.";
                typeName = "NUMBER";
                defaultValue = 3;
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Shops, market stalls, kiosks. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_meet): GVAR(pointBase) {
        scope = 2;
        displayName = "Meeting Place";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\meet_ca.paa";
        canSetArea = 0;
        canSetAreaShape = 0;
        GVAR(type) = "meet";
        class AttributeValues {
            size3[] = {5, 5, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class Capacity: Edit {
                property = QGVAR(point_capacity);
                displayName = "People";
                tooltip = "How many civilians use this spot at the same time.";
                typeName = "NUMBER";
                defaultValue = 4;
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Squares, fountains and corners where people gather and chat. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_relax): GVAR(pointBase) {
        scope = 2;
        displayName = "Relax Spot";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\wait_ca.paa";
        canSetArea = 0;
        canSetAreaShape = 0;
        GVAR(type) = "relax";
        class AttributeValues {
            size3[] = {5, 5, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class Capacity: Edit {
                property = QGVAR(point_capacity);
                displayName = "People";
                tooltip = "How many civilians use this spot at the same time.";
                typeName = "NUMBER";
                defaultValue = 2;
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Benches, parks and viewpoints where people sit. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_worship): GVAR(pointBase) {
        scope = 2;
        displayName = "Place of Worship";
        icon = QPATHTOF(ui\icon_worship_ca.paa);
        canSetArea = 0;
        canSetAreaShape = 0;
        GVAR(type) = "worship";
        class AttributeValues {
            size3[] = {5, 5, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class Capacity: Edit {
                property = QGVAR(point_capacity);
                displayName = "People";
                tooltip = "How many civilians use this spot at the same time.";
                typeName = "NUMBER";
                defaultValue = 6;
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Churches, mosques and temples. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_protest): GVAR(pointBase) {
        scope = 2;
        displayName = "Protest Site";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\attack_ca.paa";
        canSetArea = 1;
        canSetAreaShape = 1;
        GVAR(type) = "protest";
        class AttributeValues {
            size3[] = {30, 30, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class Capacity: Edit {
                property = QGVAR(point_capacity);
                displayName = "Max people";
                tooltip = "Most civilians here at once. -1 works it out from the area size (one per 20 square metres).";
                typeName = "NUMBER";
                defaultValue = -1;
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Where crowds gather when a protest is started. Direction faces the protest's target. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_park): GVAR(pointBase) {
        scope = 2;
        displayName = "Parking Spot";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\car_ca.paa";
        canSetArea = 1;
        canSetAreaShape = 0;
        GVAR(type) = "park";
        class AttributeValues {
            size3[] = {1.4, 2.8, -1};
            isRectangle = 1;
        };
        class Attributes: AttributesBase {
            class Capacity: Combo {
                property = QGVAR(point_capacity);
                displayName = "Facing";
                tooltip = "Which way parked cars face. The area is the size of the space: cars that do not fit are not parked here.";
                typeName = "NUMBER";
                defaultValue = 1;
                class Values {
                    class Forward { name = "Module direction"; value = 1; };
                    class Either { name = "Either way"; value = 2; };
                };
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "A parking space. The rectangle is the space, the direction is the way the car faces. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_exclude): GVAR(pointBase) {
        scope = 2;
        displayName = "No Civilians";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\danger_ca.paa";
        canSetArea = 1;
        canSetAreaShape = 1;
        GVAR(type) = "exclude";
        class AttributeValues {
            size3[] = {100, 100, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Civilians never spawn or walk here on this map (military bases, closed areas). Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_speed): GVAR(pointBase) {
        scope = 2;
        displayName = "Speed Limit Zone";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\car_ca.paa";
        canSetArea = 1;
        canSetAreaShape = 1;
        GVAR(type) = "speed";
        class AttributeValues {
            size3[] = {150, 150, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class Capacity: Combo {
                property = QGVAR(point_capacity);
                displayName = "Speed limit";
                tooltip = "Fastest civilian vehicles drive inside this area.";
                typeName = "NUMBER";
                defaultValue = 40;
                class Values {
                    class Kmh10 { name = "10 km/h"; value = 10; };
                    class Kmh20 { name = "20 km/h"; value = 20; };
                    class Kmh30 { name = "30 km/h"; value = 30; };
                    class Kmh40 { name = "40 km/h"; value = 40; };
                    class Kmh50 { name = "50 km/h"; value = 50; };
                    class Kmh60 { name = "60 km/h"; value = 60; };
                    class Kmh70 { name = "70 km/h"; value = 70; };
                    class Kmh80 { name = "80 km/h"; value = 80; };
                    class Kmh100 { name = "100 km/h"; value = 100; };
                    class Kmh120 { name = "120 km/h"; value = 120; };
                };
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Civilian vehicles drive at most the speed limit inside this area. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_danger): GVAR(pointBase) {
        scope = 2;
        displayName = "Danger Zone";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\danger_ca.paa";
        canSetArea = 1;
        canSetAreaShape = 1;
        GVAR(type) = "danger";
        class AttributeValues {
            size3[] = {200, 200, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Emergency services will not enter this area, civilian traffic avoids it. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_station_ems): GVAR(pointBase) {
        scope = 2;
        displayName = "Station - EMS";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\heal_ca.paa";
        canSetArea = 0;
        canSetAreaShape = 0;
        GVAR(type) = "station_ems";
        class AttributeValues {
            size3[] = {5, 5, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Ambulances respond from here. Direction is the vehicle's spawn direction. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_station_fire): GVAR(pointBase) {
        scope = 2;
        displayName = "Station - Fire";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\destroy_ca.paa";
        canSetArea = 0;
        canSetAreaShape = 0;
        GVAR(type) = "station_fire";
        class AttributeValues {
            size3[] = {5, 5, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Fire trucks respond from here. Direction is the vehicle's spawn direction. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_station_police): GVAR(pointBase) {
        scope = 2;
        displayName = "Station - Police";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\defend_ca.paa";
        canSetArea = 0;
        canSetAreaShape = 0;
        GVAR(type) = "station_police";
        class AttributeValues {
            size3[] = {5, 5, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Police respond from here. Direction is the vehicle's spawn direction. Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
    class GVAR(point_interest): GVAR(pointBase) {
        scope = 2;
        displayName = "Point of Interest";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\search_ca.paa";
        canSetArea = 1;
        canSetAreaShape = 1;
        GVAR(type) = "interest";
        class AttributeValues {
            size3[] = {15, 15, -1};
            isRectangle = 0;
        };
        class Attributes: AttributesBase {
            class Capacity: Edit {
                property = QGVAR(point_capacity);
                displayName = "Max people";
                tooltip = "Most civilians here at once. -1 works it out from the area size (one per 10 square metres).";
                typeName = "NUMBER";
                defaultValue = -1;
            };
            class ModuleDescription: ModuleDescription {};
        };
        class ModuleDescription: ModuleDescription {
            description = "Something civilians come to look at (a wreck, a gathering, a market day). Placed in a mission it adds the point for that mission; on a mapping mission export it with Tools > Civilian Map Data.";
        };
    };
};
