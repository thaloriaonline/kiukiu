function onSay(cid, words, param)
    if param == "" then
        doPlayerSendCancel(cid, "Usage: /cupomremove <coupon name>")
        return true
    end

    -- Verificar cooldown
    local lastUsage = getPlayerStorageValue(cid, 883954)
    if os.time() < lastUsage + 10 then
        doPlayerSendCancel(cid, "You must wait a bit before using this command again.")
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)  -- Efeito de poff
        return true
    end

    -- Escapar o nome do cupom para evitar problemas com caracteres especiais
    local couponName = db.escapeString(param)

    -- Consultar se o streamer_token existe
    local checkQuery = string.format("SELECT streamer_token FROM streamers WHERE streamer_token = %s", couponName)
    -- print("Executing SQL: " .. checkQuery)  -- Log da consulta de verificação

    local checkResult = db.storeQuery(checkQuery)
    if not checkResult then
        doPlayerSendCancel(cid, "Coupon '" .. param .. "' does not exist.")
		setPlayerStorageValue(cid, 883954, os.time())
        return true
    end

    -- Remover o cupom da tabela streamers
    local deleteQuery = string.format("DELETE FROM streamers WHERE streamer_token = %s", couponName)
    -- print("Executing DELETE SQL: " .. deleteQuery)  -- Log da consulta de deleção

    local result = db.executeQuery(deleteQuery)
    if not result then
        doPlayerSendCancel(cid, "Error removing coupon.")
		setPlayerStorageValue(cid, 883954, os.time())
        return true
    end

    -- Atualizar o storage com o timestamp atual
    setPlayerStorageValue(cid, 883954, os.time())

    -- Mensagem de sucesso
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Coupon '" .. param .. "' removed successfully.")
    return true
end
