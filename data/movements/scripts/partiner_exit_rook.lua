function onStepIn(cid, item, position, fromPosition)
    -- Verificar o valor do storage 732334
    local storageValue = getPlayerStorageValue(cid, 732334)

    -- Se o valor do storage for diferente de null e maior que zero
    if storageValue == -1 or storageValue <= 0 then
        -- Retornar o jogador para a posição de origem e fazer a animação de teleporte
        doTeleportThing(cid, fromPosition)
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_TELEPORT)
        return true
    end

    -- Se o valor do storage for válido, pegar o TownID do jogador
    local townId = getPlayerTown(cid)

    -- Teleportar o jogador para sua cidade natal
    doTeleportThing(cid, getTownTemplePosition(townId))
    doSendMagicEffect(getCreaturePosition(cid), CONST_ME_TELEPORT)

    return true
end