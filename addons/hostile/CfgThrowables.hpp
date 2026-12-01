/*
 * Harmless throwables for protesters. Built on chemlights (no damage, no
 * explosion) so civilians throw them with the engine's own throw animation.
 */
#define THROWABLE(NAME,DISPLAY,MODEL) \
    class GVAR(DOUBLES(ammo,NAME)): Chemlight_green { \
        model = MODEL; \
        effectsSmoke = ""; \
        timeToLive = 30; \
        hit = 0; \
        indirectHit = 0; \
        explosive = 0; \
        aiAmmoUsageFlags = 0; \
        soundHit[] = {"", 1, 1}; \
    }

#define THROWABLE_MAG(NAME,DISPLAY,MODEL) \
    class GVAR(NAME): Chemlight_green { \
        scope = 1; \
        displayName = DISPLAY; \
        ammo = QGVAR(DOUBLES(ammo,NAME)); \
        model = MODEL; \
        count = 1; \
        mass = 2; \
    }

#define THROWABLE_MUZZLE(NAME) \
    class GVAR(DOUBLES(muzzle,NAME)): ThrowMuzzle { \
        magazines[] = {QGVAR(NAME)}; \
    }

class CfgAmmo {
    class Chemlight_green;
    THROWABLE(can,"Can","\A3\Structures_F\Items\Food\Can_V3_F.p3d");
    THROWABLE(sodaCan,"Soda can","\A3\Structures_F\Items\Food\Can_V2_F.p3d");
    THROWABLE(bottle,"Bottle","\A3\Structures_F\Items\Food\BottlePlastic_V1_F.p3d");
};

class CfgMagazines {
    class Chemlight_green;
    THROWABLE_MAG(can,"Can","\A3\Structures_F\Items\Food\Can_V3_F.p3d");
    THROWABLE_MAG(sodaCan,"Soda can","\A3\Structures_F\Items\Food\Can_V2_F.p3d");
    THROWABLE_MAG(bottle,"Bottle","\A3\Structures_F\Items\Food\BottlePlastic_V1_F.p3d");
};

class CfgWeapons {
    class GrenadeLauncher;
    class Throw: GrenadeLauncher {
        muzzles[] += {QGVAR(muzzle_can), QGVAR(muzzle_sodaCan), QGVAR(muzzle_bottle)};
        class ThrowMuzzle;
        THROWABLE_MUZZLE(can);
        THROWABLE_MUZZLE(sodaCan);
        THROWABLE_MUZZLE(bottle);
    };
};
