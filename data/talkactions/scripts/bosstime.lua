local commandCooldowns = {} -- Armazena o tempo da última execução do comando por cada jogador

function onSay(player, words, param)
    local playerId = getPlayerGUID(player) -- Identifica o jogador pelo GUID
    local currentTime = os.time()
    
    -- Verifica se o jogador já usou o comando recentemente
    if commandCooldowns[playerId] and (currentTime - commandCooldowns[playerId]) < 10 then
        doPlayerSendTextMessage(player, MESSAGE_STATUS_CONSOLE_BLUE, "Please wait before using this command again.")
        return true
    end

    -- Atualiza o tempo do último uso do comando para esse jogador
    commandCooldowns[playerId] = currentTime

    local bossCooldowns = {
        [1818154] = "Baldor",
        [1818151] = "Falkor",
        [1818152] = "Devil Vorga",
        [1818153] = "Azrak Kormok",
        [2818157] = "Water Dungeon",
        [2818158] = "Air Dungeon",
        [2818159] = "Earth Dungeon",
        [2818160] = "Fire Dungeon"
    }

    local vocation = getPlayerVocation(player)
    local message = "Cooldown Time to Face the Bosses:\n"
    local bossesToShow = {}

    -- Verifica os bosses a serem mostrados com base na vocação do jogador
    if vocation == 0 then
        -- Se a vocação for 0 (Rook), mostrar apenas o Baldor
        local storage = 1818154 -- Storage do Baldor
        local lastEntryTime = getPlayerStorageValue(player, storage)
        
        if lastEntryTime and lastEntryTime > 0 then
            local elapsedTime = currentTime - lastEntryTime
            local cooldownTime = 20 * 3600 -- 20 horas
            local remainingTime = math.max(0, cooldownTime - elapsedTime)
            local hours = math.floor(remainingTime / 3600)
            local minutes = math.floor((remainingTime % 3600) / 60)
            local seconds = remainingTime % 60

            if remainingTime > 0 then
                table.insert(bossesToShow, "Baldor - " .. hours .. " hours, " .. minutes .. " minutes and " .. seconds .. " seconds.")
            else
                table.insert(bossesToShow, "Baldor - ACCESSIBLE")
            end
        else
            table.insert(bossesToShow, "Baldor - ACCESSIBLE")
        end
    else
        -- Se a vocação for diferente de 0, mostrar todos os bosses EXCETO Baldor
        for storage, bossName in pairs(bossCooldowns) do
            if bossName ~= "Baldor" then
                local lastEntryTime = getPlayerStorageValue(player, storage)
                
                if lastEntryTime and lastEntryTime > 0 then
                    local elapsedTime = currentTime - lastEntryTime
                    local cooldownTime = 20 * 3600 -- 20 horas
                    local remainingTime = math.max(0, cooldownTime - elapsedTime)
                    local hours = math.floor(remainingTime / 3600)
                    local minutes = math.floor((remainingTime % 3600) / 60)
                    local seconds = remainingTime % 60

                    if remainingTime > 0 then
                        table.insert(bossesToShow, bossName .. " - " .. hours .. " hours, " .. minutes .. " minutes and " .. seconds .. " seconds.")
                    else
                        table.insert(bossesToShow, bossName .. " - ACCESSIBLE")
                    end
                else
                    table.insert(bossesToShow, bossName .. " - ACCESSIBLE")
                end
            end
        end
    end

    -- Organiza a lista de bosses por nome
    table.sort(bossesToShow)

    -- Cria a mensagem final organizada
    for _, bossMessage in ipairs(bossesToShow) do
        message = message .. bossMessage .. "\n"
    end

    doPlayerSendTextMessage(player, MESSAGE_STATUS_CONSOLE_BLUE, message) -- Mensagem no chat azul
    return true
end
