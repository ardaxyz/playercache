local players = {}

RegisterNetEvent("esx:playerLoaded")
AddEventHandler("esx:playerLoaded", function(playerId, xPlayer)
    if not xPlayer then return end;
    local source <const> = source

    if (players[source] == nil) then
        players[source] = {
            name = xPlayer.getName(),
            group = xPlayer.getGroup(),
            job = {
                name = xPlayer.getJob().name,
                grade = xPlayer.getJob().grade
            }
        }
    end
end)

AddEventHandler("playerDropped", function()
    local source <const> = source;

    if (players[source] ~= nil) then
        players[source] = nil;
    end
end)

export("GetPlayers", function()
    return players, #players;
end)