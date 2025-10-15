function onStepIn(cid, item, fromPosition, itemEx, toPosition)
    -- Verifica se é um jogador
    if isPlayer(cid) then
        -- Verifica o storage do jogador
        local storageValue = getPlayerStorageValue(cid, 946562)

        -- Se o jogador tem o storage com valor maior que 0, teleporta para o Boss Hub
        if storageValue > 0 then
            local teleportPos = {x = 32334, y = 32216, z = 15}
            doTeleportThing(cid, teleportPos)
            doSendMagicEffect(teleportPos, CONST_ME_TELEPORT)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have been teleported to the Boss Hub.")
        else
            -- Se o jogador não tem o storage, teleporta para uma posição alternativa
            local noAccessPos = {x = 32353, y = 32221, z = 7}
            doTeleportThing(cid, noAccessPos)
            doSendMagicEffect(noAccessPos, CONST_ME_TELEPORT)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You do not have access to the Boss Hub.")
        end
    end

    return true
end
