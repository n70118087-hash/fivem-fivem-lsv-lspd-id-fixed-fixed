local QBCore = exports['qb-core']:GetCoreObject()

-- Server Event: Empfängt Daten vom ausweisenden Spieler und sendet sie an den Ziel-Spieler
RegisterNetEvent('lsv_lspd_id:server:showID', function(targetServerId, playerData)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    
    if not Player then return end

    -- Optional: Prüfen ob der Ziel-Spieler existiert
    local TargetPlayer = QBCore.Functions.GetPlayer(targetServerId)
    if not TargetPlayer then return end

    -- Client Event beim Ziel-Spieler auslösen
    TriggerClientEvent('lsv_lspd_id:client:showID', targetServerId, playerData)
end)

print('^2[LSV_LSPD_ID]^7 - Script geladen!')