function onSay(cid, words, param)
    -- Verifica se o jogador está em cooldown
    local cooldownTime = getPlayerStorageValue(cid, 883952)
    if cooldownTime > os.time() then
        local remainingTime = cooldownTime - os.time()
        doPlayerSendCancel(cid, string.format("You must wait %d seconds before using this command again.", remainingTime))
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF) -- Efeito poff
        return true
    end

    -- Obtém o player_id do jogador
    local playerId = getPlayerGUID(cid)

    -- Consulta as informações do parceiro na tabela partiner_system
    local checkQuery = string.format("SELECT Valor_Resgate FROM partiner_system WHERE player_id = %d", playerId)

    local checkResult = db.storeQuery(checkQuery)
    if not checkResult then
        doPlayerSendCancel(cid, "You cannot use this command.")
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)  -- Efeito de poff
        return true
    end

    -- Pegar os dados do parceiro
    local valorResgate = result.getDataInt(checkResult, "Valor_Resgate")

    -- Formatar a mensagem final
    local valorResgateText = (valorResgate and valorResgate > 0) and string.format("You have %d points to redeem.", valorResgate) or "You have no points to redeem."

    -- Enviar mensagem ao parceiro
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, valorResgateText)

    -- Atualiza o cooldown no storage para 10 segundos
    setPlayerStorageValue(cid, 883952, os.time() + 10)

    -- Libera o resultado da consulta
    result.free(checkResult)
    
    return true
end
