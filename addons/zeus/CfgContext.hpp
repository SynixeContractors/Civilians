class zen_context_menu_actions {
    class GVAR(civ) {
        displayName = "Civilian";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\talk_ca.paa";
        condition = QUOTE(_this call FUNC(contextCondition));
        priority = 5;

        class Stop {
            displayName = "Stop";
            statement = QUOTE([ARR_2(_this,'stop')] call FUNC(contextCommand));
            condition = QUOTE([ARR_2(_this,'stop')] call FUNC(contextAvailable));
        };
        class CarryOn {
            displayName = "Carry on";
            statement = QUOTE([ARR_2(_this,'carryOn')] call FUNC(contextCommand));
            condition = QUOTE([ARR_2(_this,'carryOn')] call FUNC(contextAvailable));
        };
        class GoHome {
            displayName = "Go home / shelter";
            statement = QUOTE([ARR_2(_this,'goHome')] call FUNC(contextCommand));
            condition = QUOTE([ARR_2(_this,'goHome')] call FUNC(contextAvailable));
        };
        class Leave {
            displayName = "Leave the area";
            statement = QUOTE([ARR_2(_this,'leave')] call FUNC(contextCommand));
            condition = QUOTE([ARR_2(_this,'leave')] call FUNC(contextAvailable));
        };
        class Calm {
            displayName = "Calm down";
            statement = QUOTE([ARR_2(_this,'calm')] call FUNC(contextCommand));
            condition = QUOTE([ARR_2(_this,'calm')] call FUNC(contextAvailable));
        };
        class Panic {
            displayName = "Panic";
            statement = QUOTE([ARR_2(_this,'panic')] call FUNC(contextCommand));
            condition = QUOTE([ARR_2(_this,'panic')] call FUNC(contextAvailable));
        };
        class Surrender {
            displayName = "Surrender";
            statement = QUOTE([ARR_2(_this,'surrender')] call FUNC(contextCommand));
            condition = QUOTE([ARR_2(_this,'surrender')] call FUNC(contextAvailable));
        };
        class Informant {
            displayName = "Make informant";
            statement = QUOTE([ARR_2(_this,'informant')] call FUNC(contextCommand));
            condition = QUOTE([ARR_2(_this,'informant')] call FUNC(contextAvailable));
        };
        class Insurgent {
            displayName = "Take up arms (insurgent)";
            statement = QUOTE([ARR_2(_this,'insurgent')] call FUNC(contextCommand));
            condition = QUOTE([ARR_2(_this,'insurgent')] call FUNC(contextAvailable));
        };
        class Release {
            displayName = "Release from civilian AI";
            statement = QUOTE([ARR_2(_this,'forget')] call FUNC(contextCommand));
        };
    };
};
