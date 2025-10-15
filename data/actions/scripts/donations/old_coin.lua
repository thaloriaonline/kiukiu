local coinCooldown = {} -- Tabela para armazenar o cooldown por jogador

function onUse(cid, item, frompos, item2, topos)
    local points = item.type
    local playerId = getPlayerGUID(cid) -- Obtém o ID único do jogador
    local currentTime = os.time()
    local cooldownTime = 3 -- Cooldown em segundos

    -- Verifica se o jogador já tem um cooldown ativo
    if coinCooldown[playerId] and (currentTime - coinCooldown[playerId]) < cooldownTime then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You must wait " .. (cooldownTime - (currentTime - coinCooldown[playerId])) .. " seconds before using this again.")
        return true
    end

    if points > 0 then
        doAccountAddPoints(cid, points)
        doRemoveItem(item.uid, points)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You received " .. points .. " premium points.")
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_MAGIC_BLUE) -- Aplica o efeito na posição do jogador
        
        coinCooldown[playerId] = currentTime -- Atualiza o tempo de cooldown para o jogador
    else
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "There are no points to be added.")
    end

    return true
end


-- function onUse(cid, item, frompos, item2, topos)
-- local points = 1
-- doAccountAddPoints(cid, points)
-- doRemoveItem(item.uid, 1)
-- return doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"You received "..points.." premium points.")
-- end