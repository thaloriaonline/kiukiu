function onSay(cid, words, param)
    if param == "" then
        doPlayerSendCancel(cid, "Usage: /removeptr <player name>")
        return true
    end

    -- Escapar o nome do jogador para evitar problemas com caracteres especiais
    local playerName = db.escapeString(param)

    -- Verificar se o jogador existe na tabela de jogadores
    local accountIdQuery = string.format("SELECT id FROM players WHERE name = %s", playerName)

    local accountResult = db.storeQuery(accountIdQuery)
    if not accountResult then
        doPlayerSendCancel(cid, "Player '" .. param .. "' does not exist in the database.")
        return true
    end

    -- Pegar o id do jogador
    local playerId = result.getDataInt(accountResult, "id")

    -- Verificar se o jogador está no sistema de parceria
    local checkQuery = string.format("SELECT Pegou_Reward, Valor_Vendido, Valor_Resgate, Data_Ultimo_Resgate, Qtd_Resg_Feitos FROM partiner_system WHERE Player_id = %d", playerId)

    local checkResult = db.storeQuery(checkQuery)
    if not checkResult then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Player '" .. param .. "' is not in the partner system.")
        return true
    end

    -- Verificando as colunas para decidir se permite a remoção
    local pegouReward = result.getDataInt(checkResult, "Pegou_Reward")
    local valorVendido = result.getDataInt(checkResult, "Valor_Vendido")
    local valorResgate = result.getDataInt(checkResult, "Valor_Resgate")
    local dataUltimoResgate = result.getDataInt(checkResult, "Data_Ultimo_Resgate")
    local qtdResgFeitos = result.getDataInt(checkResult, "Qtd_Resg_Feitos")

    -- Log de depuração para verificar os valores
    -- print("Pegou_Reward: " .. pegouReward)
    -- print("Valor_Vendido: " .. tostring(valorVendido))
    -- print("Valor_Resgate: " .. tostring(valorResgate))
    -- print("Data_Ultimo_Resgate: " .. tostring(dataUltimoResgate))
    -- print("Qtd_Resg_Feitos: " .. tostring(qtdResgFeitos))

    -- Verificando as condições para não permitir a remoção
    if (pegouReward > 0) or 
       (valorVendido > 0) or 
       (valorResgate > 0) or 
       (dataUltimoResgate > 0) or 
       (qtdResgFeitos > 0) then

        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Player '" .. param .. "' cannot be removed from the partner system. Please contact Administrator Willian for assistance.")
        return true
    end

    -- Remover o jogador do sistema de parceria
    local deleteQuery = string.format("DELETE FROM partiner_system WHERE Player_id = %d", playerId)

    local result = db.executeQuery(deleteQuery)
    if not result then
        doPlayerSendCancel(cid, "Error removing player from partner system.")
        return true
    end

    -- Mensagem de sucesso
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Player '" .. param .. "' has been successfully removed from the partner system.")
    return true
end
