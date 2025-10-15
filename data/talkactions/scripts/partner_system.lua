function onSay(cid, words, param)
    if param == "" then
        doPlayerSendCancel(cid, "Usage: /addptr <player name>")
        return true
    end

    -- Escapar o nome do jogador para evitar problemas com caracteres especiais
    local playerName = db.escapeString(param)

    -- Verificar se o jogador existe no banco de dados, mesmo offline
    local accountIdQuery = string.format("SELECT id, account_id FROM players WHERE name = %s", playerName)
    -- print("Executing SQL: " .. accountIdQuery)  -- Log da consulta SQL

    local accountResult = db.storeQuery(accountIdQuery)
    if not accountResult then
        -- print("No result found for player: " .. param)  -- Log se não encontrar resultado
        doPlayerSendCancel(cid, "Player '" .. param .. "' does not exist in the database.")
        return true
    end

    -- Pegar id e account_id do jogador
    local playerId = result.getDataInt(accountResult, "id")
    local accountId = result.getDataInt(accountResult, "account_id")

    -- Consulta para verificar se o jogador já está no sistema de parcerias
    local checkQuery = string.format("SELECT Player_id FROM partiner_system WHERE Player_id = %d", playerId)
    -- print("Executing SQL: " .. checkQuery)  -- Log da consulta de verificação

    local checkResult = db.storeQuery(checkQuery)
    if checkResult then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Player '" .. param .. "' is already in the partner system.")
        return true
    end

    -- Inserir o player no sistema de parceria
    local insertQuery = string.format([[
        INSERT INTO partiner_system (account_id, Player_id, Player_name, Pegou_Reward, Valor_Vendido, Valor_Resgate, Data_Ultimo_Resgate)
        VALUES (%d, %d, '%s', 0, NULL, NULL, NULL)
    ]], accountId, playerId, param)

    -- print("Executing INSERT SQL: " .. insertQuery)  -- Log da consulta de inserção

    local result = db.executeQuery(insertQuery)
    if not result then
        doPlayerSendCancel(cid, "Error adding player to partner system.")
        return true
    end

    -- Mensagem de sucesso
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Player '" .. param .. "' added to partner system successfully.")
    return true
end
