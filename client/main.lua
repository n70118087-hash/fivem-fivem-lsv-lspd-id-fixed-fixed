local QBCore = exports['qb-core']:GetCoreObject()
local isIdShowing = false
local hideTimer = nil

-- Nur wichtige Fehler-Checks behalten
if not Config then
    print('^1[LSV_LSPD_ID]^7 - FEHLER: Config.lua wurde NICHT geladen! Prüfe fxmanifest.lua')
end

function GetNearestPlayer()
    local playerPed = PlayerPedId()
    local coords = GetEntityCoords(playerPed)
    local nearestPlayer = -1
    local nearestDist = Config.MaxDistance or 4.0
    
    for _, player in ipairs(GetActivePlayers()) do
        if player ~= PlayerId() then
            local targetPed = GetPlayerPed(player)
            local targetCoords = GetEntityCoords(targetPed)
            local dist = #(coords - targetCoords)
            
            if dist < nearestDist then
                nearestDist = dist
                nearestPlayer = GetPlayerServerId(player)
            end
        end
    end
    return nearestPlayer
end

RegisterCommand('pdid', function(source, args, rawCommand)
    local playerData = QBCore.Functions.GetPlayerData()
    
    if not playerData then 
        print('^1[LSV_LSPD_ID]^7 - FEHLER: playerData ist nil!')
        return 
    end

    local job = playerData.job
    if job.name ~= 'police' then
        QBCore.Functions.Notify('Du bist kein Polizeibeamter!', 'error')
        return
    end

    -- Debug-Modus: Nur wenn aktiviert loggen
    if Config.Debug then
        print('^2[LSV_LSPD_ID]^7 - Debug-Modus: Zeige ID lokal an.')
        showPoliceID(playerData)
    end

    local nearestPlayer = GetNearestPlayer()
    if nearestPlayer ~= -1 then
        TriggerServerEvent('lsv_lspd_id:server:showID', nearestPlayer, playerData)
    else
        if not Config.Debug then
            QBCore.Functions.Notify('Kein Spieler in der Nähe!', 'error')
        end
    end
end, false)

function showPoliceID(playerData)
    if isIdShowing and hideTimer then
        ClearTimeout(hideTimer)
    end

    local sendData = {
        action = 'showID',
        data = {
            firstName = playerData.charinfo.firstname,
            lastName = playerData.charinfo.lastname,
            rank = playerData.job.grade.name,
            citizenId = playerData.citizenid,
            birthDate = playerData.charinfo.birthdate,
            badgeNumber = 'PD-01'
        }
    }
    
    SendNUIMessage(sendData)
    isIdShowing = true
    SetNuiFocus(true, false)

    hideTimer = SetTimeout(10000, function()
        if isIdShowing then
            hidePoliceID()
        end
    end)
end

function hidePoliceID()
    if not isIdShowing then return end
    
    isIdShowing = false
    SendNUIMessage({ action = 'hideID' })
    SetNuiFocus(false, false)
    
    if hideTimer then
        ClearTimeout(hideTimer)
        hideTimer = nil
    end
end

RegisterNUICallback('closeID', function(data, cb)
    hidePoliceID()
    cb('ok')
end)

RegisterNetEvent('lsv_lspd_id:client:showID', function(data)
    showPoliceID(data)
end)