local ATV_MODELS = {
    [`blazer`] = true,
    [`blazer2`] = true,
    [`blazer3`] = true,
    [`blazer4`] = true,
    [`verus`] = true
}

CreateThread(function()
    while true do
        local waitMs = 1000
        if GetPlayerWantedLevel(PlayerId()) > 0 then
            waitMs = 500
            local playerPed = PlayerPedId()
            local handle, ped = FindFirstPed()
            local success = true
            while success do
                if DoesEntityExist(ped) and not IsPedAPlayer(ped) and IsPedInAnyVehicle(ped, false) then
                    local vehicle = GetVehiclePedIsIn(ped, false)
                    if ATV_MODELS[GetEntityModel(vehicle)] and #(GetEntityCoords(playerPed) - GetEntityCoords(ped)) <= 40.0 then
                        TaskLeaveVehicle(ped, vehicle, 256)
                        TaskCombatPed(ped, playerPed, 0, 16)
                    end
                end
                success, ped = FindNextPed(handle)
            end
            EndFindPed(handle)
        end
        Wait(waitMs)
    end
end)
