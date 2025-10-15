function onSay(cid, words, param)
    -- Verificar cooldown
    local lastUsage = getPlayerStorageValue(cid, 883955)
    if os.time() < lastUsage + 3 then
        doPlayerSendCancel(cid, "You must wait a bit before using this command again.")
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)  -- Efeito de poff
        return true
    end

    -- Consultar todos os cupons na tabela streamers
    local checkQuery = "SELECT streamer_token FROM streamers"
    -- print("Executing SQL: " .. checkQuery)  -- Log da consulta

    local checkResult = db.storeQuery(checkQuery)
    if not checkResult then
        doPlayerSendCancel(cid, "No coupons found.")
		setPlayerStorageValue(cid, 883955, os.time())
        return true
    end

    local coupons = {}
    repeat
        local couponToken = result.getDataString(checkResult, "streamer_token")
        table.insert(coupons, couponToken)
    until not result.next(checkResult)

    -- Liberação do resultado não é necessária se a função não existir
    -- db.freeResult(checkResult)  -- Removido

    if #coupons == 0 then
        doPlayerSendCancel(cid, "No coupons found.")
		setPlayerStorageValue(cid, 883955, os.time())
        return true
    end

    -- Montar a mensagem com todos os cupons, cada um em uma nova linha
    local couponList = table.concat(coupons, "\n")
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Registered Coupons:\n" .. couponList)

    -- Atualizar o storage com o timestamp atual
    setPlayerStorageValue(cid, 883955, os.time())

    return true
end
