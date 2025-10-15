local bossCooldowns = {
    [1818151] = "Falkor",
    [1818152] = "Devil Vorga",
    [1818153] = "Azrak Kormok",
	[2818157] = "Water Dungeon",
	[2818158] = "Air Dungeon",
	[2818159] = "Earth Dungeon",
	[2818160] = "Fire Dungeon"
}

function onUse(player, item, fromPosition, itemEx, toPosition)
    -- Verifica o tempo de cooldown para cada boss
    local message = "Cooldown Time to Face the Bosses:\n"
    local currentTime = os.time()

    for storage, bossName in pairs(bossCooldowns) do
        local lastEntryTime = getPlayerStorageValue(player, storage)
        if lastEntryTime then
            local elapsedTime = currentTime - lastEntryTime
            local cooldownTime = 20 * 3600 -- Tempo de Cooldown em segundos (20 horas)
            local remainingTime = math.max(0, cooldownTime - elapsedTime)
            local hours = math.floor(remainingTime / 3600)
            local minutes = math.floor((remainingTime % 3600) / 60)
            local seconds = remainingTime % 60

            if remainingTime > 0 then
                message = message .. bossName .. " - " .. hours .. " hours, " .. minutes .. " minutes and " .. seconds .. " seconds.\n"
            else
                message = message .. bossName .. " - ACCESSIBLE\n"
            end
        else
            message = message .. bossName .. " - ACCESSIBLE\n"
        end
    end

    -- Envia a mensagem para o player
    doPlayerSendTextMessage(player, MESSAGE_INFO_DESCR, message)

    return true
end
