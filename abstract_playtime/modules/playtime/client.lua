local Config = lib.require('config.client')

AddEventHandler('ox_inventory:currentWeapon', function(weapon)
    if not weapon then return end
    if Config.bypass and Config.bypass.weapons then
        for _, bypassWeapon in ipairs(Config.bypass.weapons) do
            if weapon.name:upper() == bypassWeapon:upper() then
                return 
            end
        end
    end
    TriggerServerEvent('abs_playtime:checkWeapon', weapon)
end)

RegisterNetEvent('abs_playtime:removeWeapon', function()
    local ped = PlayerPedId()
    RemoveAllPedWeapons(ped, true)
end)

RegisterNetEvent('showPlaytimeDialog', function(data)
    local message = string.format(
        'Hello, **%s**!\n\n**Playtime Stats:**\n- Days: %s\n- Hours: %s\n- Minutes: %s\n\n> You need at least **%d hours** of total playtime to use or equip a weapon.',
        data.name, data.days, data.hours, data.minutes, Config.settings.dialogHours
    )
    lib.alertDialog({
        header = 'Abstract Playtime',
        content = message,
        centered = true,
        cancel = false
    })
end)
