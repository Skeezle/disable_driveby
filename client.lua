-- Un comment your preferred option below to disable drive-by shooting for drivers only or for everyone in a vehicle. By default, only drivers are blocked from shooting while passengers can still shoot.

-- -- Disable drive-by shooting for drivers only (passengers can shoot)
CreateThread(function()
    while true do
        local ped = PlayerPedId()
        local veh = GetVehiclePedIsIn(ped, false)

        if veh ~= 0 then
            local isDriver = GetPedInVehicleSeat(veh, -1) == ped

            if isDriver then
                -- Block only the driver
                SetPlayerCanDoDriveBy(PlayerId(), false)

                DisableControlAction(0, 24, true)  -- INPUT_ATTACK
                DisableControlAction(0, 25, true)  -- INPUT_AIM
                DisableControlAction(0, 68, true)  -- INPUT_VEH_AIM
                DisableControlAction(0, 69, true)  -- INPUT_VEH_ATTACK
                DisableControlAction(0, 70, true)  -- INPUT_VEH_ATTACK2
                DisableControlAction(0, 114, true) -- INPUT_VEH_FLY_ATTACK
                DisableControlAction(0, 140, true) -- melee light
                DisableControlAction(0, 141, true) -- melee heavy
                DisableControlAction(0, 142, true) -- melee alternate

                DisablePlayerFiring(PlayerId(), true)
                Wait(0)
            else
                -- Allow passengers to shoot
                SetPlayerCanDoDriveBy(PlayerId(), true)
                Wait(300)
            end
        else
            -- On foot = normal
            SetPlayerCanDoDriveBy(PlayerId(), true)
            Wait(300)
        end
    end
end)

--No vehicle shooting at all (drivers and passengers)

-- CreateThread(function()
--     while true do
--         local ped = PlayerPedId()
--         local inVeh = IsPedInAnyVehicle(ped, false)

--         if inVeh then
--             SetPlayerCanDoDriveBy(PlayerId(), false)

--             DisableControlAction(0, 24, true)  -- INPUT_ATTACK
--             DisableControlAction(0, 25, true)  -- INPUT_AIM
--             DisableControlAction(0, 68, true)  -- INPUT_VEH_AIM
--             DisableControlAction(0, 69, true)  -- INPUT_VEH_ATTACK
--             DisableControlAction(0, 70, true)  -- INPUT_VEH_ATTACK2
--             DisableControlAction(0, 91, true)  -- INPUT_VEH_PASSENGER_AIM
--             DisableControlAction(0, 92, true)  -- INPUT_VEH_PASSENGER_ATTACK
--             DisableControlAction(0, 114, true) -- INPUT_VEH_FLY_ATTACK
--             DisableControlAction(0, 140, true) -- melee light
--             DisableControlAction(0, 141, true) -- melee heavy
--             DisableControlAction(0, 142, true) -- melee alternate


--             DisablePlayerFiring(PlayerId(), true)

--             Wait(0)
--         else
--             SetPlayerCanDoDriveBy(PlayerId(), true)
--             Wait(300)
--         end
--     end
-- end)
