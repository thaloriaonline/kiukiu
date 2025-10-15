function onUse(cid, item, fromPosition, itemEx, toPosition)
    local storageId = 2818158
    local storageValue = getPlayerStorageValue(cid, storageId)
    
    -- Se a storage for menor que 0 (-1 ou não definida), o tempo já está resetado
    if storageValue < 0 then
        doSendMagicEffect(getThingPos(cid), CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "It is not possible. The time is already reset.")
        return true
    end

    -- Se remover o item com sucesso, reseta o tempo da Water Dungeon
    if doRemoveItem(item.uid, 1) then
        doSendMagicEffect(getThingPos(cid), CONST_ME_MAGIC_BLUE)  -- efeito de brilho no player
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "The Water Dungeon time has been reset.")
        setPlayerStorageValue(cid, storageId, -1)
    end

    return true
end