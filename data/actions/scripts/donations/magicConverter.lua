local config = {
    itemInactive = 8815, -- ID do item desativado
    itemActive = 8816,   -- ID do item ativado
    delayTime = 3,       -- Delay de 3 segundos para ativar/desativar
    storageDelay = 12345 -- Storage para o delay
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    local currentTime = os.time()
    local lastUse = getPlayerStorageValue(cid, config.storageDelay)
    
    -- Verifica se está no delay
    if lastUse > currentTime then
        local remainingTime = lastUse - currentTime
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Try again in " .. remainingTime .. " seconds.")
        return true
    end
    
    -- Atualiza o storage com o novo tempo de delay
    setPlayerStorageValue(cid, config.storageDelay, currentTime + config.delayTime)

    -- Alterna entre ativo e inativo
    if item.itemid == config.itemInactive then
        doTransformItem(item.uid, config.itemActive)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Magic Gold Converter activated.")
    else
        doTransformItem(item.uid, config.itemInactive)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Magic Gold Converter deactivated.")
    end
    
    return true
end
