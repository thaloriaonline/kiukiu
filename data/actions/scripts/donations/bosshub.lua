function onUse(cid, item, fromPosition, itemEx, toPosition)
    -- Verifica se o player já tem o storage 946562 com valor 1 ou maior
    local storageValue = getPlayerStorageValue(cid, 946562)

    if storageValue >= 1 then
        -- Se o player já tem acesso, aplica a animação POFF e a mensagem
        doSendMagicEffect(getThingPos(cid), CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING, "You already have access to the Boss Hub.")
    else
        -- Verifica se o item foi removido com sucesso
        if doRemoveItem(item.uid, 1) then
            -- Adiciona o storage ao player
            setPlayerStorageValue(cid, 946562, 1)
            
            -- Aplica a animação de brilho no player
            doSendMagicEffect(getThingPos(cid), 12)
            
            -- Envia a mensagem verde
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have received access to the Boss Hub.")
        else
            -- Caso não tenha removido o item, nada acontece
            doPlayerSendCancel(cid, "You do not have the required item.")
        end
    end

    return true
end
