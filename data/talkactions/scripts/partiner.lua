function onSay(cid, words, param)
    -- Verificar se o jogador está em cooldown
    local cooldownTime = getPlayerStorageValue(cid, 883953)
    if cooldownTime > os.time() then
        local remainingTime = cooldownTime - os.time()
        doPlayerSendCancel(cid, string.format("You must wait %d seconds before using this command again.", remainingTime))
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF) -- Efeito poff
        return true
    end

    -- Verificar se o jogador está na tabela partiner_system
    local playerId = getPlayerGUID(cid)
    local checkQuery = string.format("SELECT Pegou_Reward FROM partiner_system WHERE Player_id = %d", playerId)
    local checkResult = db.storeQuery(checkQuery)

    -- Se o jogador não estiver na tabela, enviar mensagem
    if not checkResult then
        doPlayerSendCancel(cid, "You are not a partner.")
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
		setPlayerStorageValue(cid, 883953, os.time() + 10)
        return true
    end

    -- Pegar o valor de Pegou_Reward
    local pegouReward = result.getDataInt(checkResult, "Pegou_Reward")

    -- Se Pegou_Reward for 0, continuar, caso contrário, informar que ele não pode teleportar
    if pegouReward ~= 0 then
        doPlayerSendCancel(cid, "You have already claimed your reward.")
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
		setPlayerStorageValue(cid, 883953, os.time() + 10)
        return true
    end

    if not getTileInfo(getThingPos(cid)).protection then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can only use this command inside the Protection Zone.")
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
		setPlayerStorageValue(cid, 883953, os.time() + 10)
        return true
    end

    -- Verificar a posição atual do jogador
    local playerPos = getPlayerPosition(cid)
    local x, y, z = playerPos.x, playerPos.y, playerPos.z

    -- Definir as coordenadas das áreas restritas
    local area1_min = {x = 32212, y = 32194, z = 7}
    local area1_max = {x = 32253, y = 32223, z = 7}
    local area2_min = {x = 32200, y = 32147, z = 7}
    local area2_max = {x = 32235, y = 32179, z = 7}

    -- Verificar se está dentro da primeira área restrita
    local inArea1 = x >= area1_min.x and x <= area1_max.x and y >= area1_min.y and y <= area1_max.y and z == area1_min.z
    -- Verificar se está dentro da segunda área restrita
    local inArea2 = x >= area2_min.x and x <= area2_max.x and y >= area2_min.y and y <= area2_max.y and z == area2_min.z

    -- Se o jogador estiver em uma das áreas restritas, enviar mensagem e não teleportar
    if inArea1 or inArea2 then
        doPlayerSendCancel(cid, "You are already in the reward room.")
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
        return true
    end

    -- Salvar a cidade natal do jogador no storage
    local townId = getPlayerTown(cid)
    setPlayerStorageValue(cid, 732324, townId)

    -- Teleportar o jogador com base no TownID
    local teleportPosition
    if townId == 12 then
        teleportPosition = {x = 32217, y = 32165, z = 7}
    else
        teleportPosition = {x = 32233, y = 32209, z = 7}
    end

    doTeleportThing(cid, teleportPosition)
    doSendMagicEffect(getCreaturePosition(cid), CONST_ME_TELEPORT)

    -- Atualiza o cooldown no storage para 10 segundos
    setPlayerStorageValue(cid, 883953, os.time() + 10)

    return true
end
