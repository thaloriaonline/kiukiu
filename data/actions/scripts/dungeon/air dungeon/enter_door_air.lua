function onUse(cid, item, fromPosition, itemEx, toPosition)
    local storageId = 2818158
    local cooldownTime = 20 * 3600 -- 20 horas em segundos
    local storageValue = getPlayerStorageValue(cid, storageId)
    local currentTime = os.time()

    -- Apenas verifica se já passou o tempo
    if storageValue > 0 and currentTime - storageValue < cooldownTime then
        local remainingTime = cooldownTime - (currentTime - storageValue)
        local hours = math.floor(remainingTime / 3600)
        local minutes = math.floor((remainingTime % 3600) / 60)
        local seconds = remainingTime % 60
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 
            string.format("You need to wait: %d hours, %d minutes, and %d seconds.", hours, minutes, seconds))
        doSendMagicEffect(getThingPos(cid), CONST_ME_POFF)
        return true
    end

    -- Caso o cooldown tenha expirado, libera a entrada
    -- Transforma a porta para o estado aberto
    if item.itemid == 1225 then
        doTransformItem(item.uid, 1226) -- Transforma para porta aberta
    end
    doTeleportThing(cid, toPosition, true)

    return true
end
