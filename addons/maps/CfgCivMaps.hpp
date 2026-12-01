/*
 * Per terrain civilian data.
 *   nation  - default CfgCivNations entry for the terrain
 *   climate - Temperate, Summer, Arid or Winter (picks unitsWinter etc. in roles)
 *   points  - edited in Eden (Tools > Civilian Map Data), then exported and embedded:
 *             Export to clipboard, save as text, run: python3 tools/embed_map_data.py <file>
 *             which writes data/<World>.hpp and adds an #include at the end of this class.
 *             Load back with Tools > Civilian Map Data > Load from clipboard, or re-export.
 *             Format: {type, x, y, zATL, dir, a, b, angle, isRectangle, capacity}
 *
 * Missions can add their own class CfgCivMaps in description.ext, it is merged on top.
 */
class CfgCivMaps {
    class Default {
        nation = "";
        climate = "Temperate";
        points[] = {};
    };

    class Altis: Default { nation = "Altian"; climate = "Summer"; };
    class Stratis: Default { nation = "Altian"; climate = "Summer"; };
    class Malden: Default { nation = "Altian"; climate = "Summer"; };
    class Tanoa: Default { nation = "Tanoan"; climate = "Summer"; };
    class Enoch: Default { nation = "Livonia"; climate = "Temperate"; };
    class takistan: Default { nation = "Takistan"; climate = "Arid"; };
    class mountains_acr: Default { nation = "Takistan"; climate = "Arid"; };
    class zargabad: Default { nation = "Takistan"; climate = "Arid"; };
    class Kunduz: Default { nation = "Takistan"; climate = "Arid"; };
    class lythium: Default { nation = "Takistan"; climate = "Arid"; };
    class Chernarus: Default { nation = "Chernarus"; climate = "Temperate"; };
    class Chernarus_Summer: Default { nation = "Chernarus"; climate = "Summer"; };
    class Chernarus_Winter: Default { nation = "Chernarus"; climate = "Winter"; };
    class chernarus_2020: Default { nation = "Chernarus"; climate = "Temperate"; };
    class woodland_acr: Default { nation = "Chernarus"; climate = "Temperate"; };
    class sara: Default { nation = "Sahrani"; climate = "Summer"; };
    class sara_dbe1: Default { nation = "Sahrani"; climate = "Summer"; };
    class saralite: Default { nation = "Sahrani"; climate = "Summer"; };
    class SPE_Normandy: Default { nation = "Brienne"; climate = "Temperate"; };
};
