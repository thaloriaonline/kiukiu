function onUse(cid, item, fromPosition, itemEx, toPosition)
    -- Verifica se o player está em batalha
    if getCreatureCondition(cid, CONDITION_INFIGHT) then
        doSendMagicEffect(getThingPos(cid), CONST_ME_POFF)
        doPlayerSendCancel(cid, "You cannot use the teleport while in battle.")
        return true
    end

    -- Verifica se o player está tentando usar o scroll antes do cooldown
    local lastUse = getPlayerStorageValue(cid, 5487973) -- Usando o storage 5487973 como exemplo
    if lastUse ~= -1 and os.time() - lastUse < 10 then
        local remainingTime = 10 - (os.time() - lastUse)
        doPlayerSendCancel(cid, "You must wait " .. remainingTime .. " more seconds before using the scroll again.")
		doSendMagicEffect(getThingPos(cid), CONST_ME_POFF)
        return true
    end

    -- Remove o item primeiro
    if doRemoveItem(item.uid, 1) then
        -- Atualiza o tempo de uso do item
        setPlayerStorageValue(cid, 5487973, os.time())

        -- Obtém a posição do templo
        local templePos = getTownTemplePosition(getPlayerTown(cid))

        -- Teleporta o player
        doTeleportThing(cid, templePos)
        doSendMagicEffect(templePos, CONST_ME_TELEPORT)
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have been teleported to the temple.")
    else
        -- Caso o item não tenha sido removido, não faz nada
        doPlayerSendCancel(cid, "You don't have the item to teleport.")
    end

    return true
end
