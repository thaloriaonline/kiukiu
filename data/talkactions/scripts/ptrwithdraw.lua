function onSay(cid, words, param)
    -- Verifica se o jogador está em cooldown
    local cooldownTime = getPlayerStorageValue(cid, 883951)
    if cooldownTime > os.time() then
        local remainingTime = cooldownTime - os.time()
        doPlayerSendCancel(cid, string.format("You must wait %d seconds before using this command again.", remainingTime))
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF) -- Efeito poff
        return true
    end

    -- Obtém o player_id do jogador
    local playerId = getPlayerGUID(cid)

    -- Consulta as informações do parceiro na tabela partiner_system
    local checkQuery = string.format("SELECT Valor_Resgate, Data_Ultimo_Resgate, Qtd_Resg_Feitos, Total_Resgatado FROM partiner_system WHERE player_id = %d", playerId)

    local checkResult = db.storeQuery(checkQuery)
    if not checkResult then
        doPlayerSendCancel(cid, "You cannot use this command.")
        return true
    end

    -- Pegar os dados do parceiro
    local valorResgate = result.getDataInt(checkResult, "Valor_Resgate")
    if valorResgate <= 0 then
        doPlayerSendCancel(cid, "You have no points to withdraw.")
        result.free(checkResult)
		setPlayerStorageValue(cid, 883951, os.time() + 10)
        return true
    end

    -- Adicionar os pontos à conta do jogador
    doAccountAddPoints(cid, valorResgate)

    -- Zerar a coluna Valor_Resgate
    local updateQuery = string.format("UPDATE partiner_system SET Valor_Resgate = 0, Data_Ultimo_Resgate = NOW(), Qtd_Resg_Feitos = Qtd_Resg_Feitos + 1, Total_Resgatado = Total_Resgatado + %d WHERE player_id = %d", valorResgate, playerId)
    db.query(updateQuery)

    -- Enviar mensagem ao jogador
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, string.format("Thank you for your support! You have successfully withdrawn %d points.", valorResgate))
    
    -- Adicionar efeito 43
    doSendMagicEffect(getCreaturePosition(cid), 43)

    -- Atualiza o cooldown no storage para 10 segundos
    setPlayerStorageValue(cid, 883951, os.time() + 10)

    -- Libera o resultado da consulta
    result.free(checkResult)
    
    return true
end
