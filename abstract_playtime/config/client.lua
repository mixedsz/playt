return {
    settings = {
        -- Some reason someone requested this stupid idea lol to be configurable that way to not let players know hours they need to use a weapon kinda stupid but aye...
        ---@type number
        dialogHours = 24,
    },

    bypass = {
        -- Jobs that are allowed to bypass restriction checks.
        ---@type table<string>
        jobs = {
            'police',
            'ambulance'
        },

        -- Weapons that are allowed to bypass usage restrictions.
        ---@type table<string>
        weapons = {
            'WEAPON_PETROLCAN',
            'WEAPON_NIGHTSTICK',
        }
    }
}
