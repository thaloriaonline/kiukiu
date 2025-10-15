function onSay(cid, words, param)
    -- Encontrar a última vírgula para separar o percentual do nome do cupom e do jogador
    local lastComma = param:reverse():find(",")
    if not lastComma then
        doPlayerSendCancel(cid, "Usage: /cupomadd <player name>, <coupon name>, <percent>")
        return true
    end

    -- Separar os parâmetros
    local percentStr = param:sub(-lastComma + 1):gsub("^%s*,%s*", "")  -- Obter o percentual
    local couponAndPlayer = param:sub(1, -lastComma - 1)  -- Obter nome do jogador e do cupom

    -- Separar o nome do jogador e o nome do cupom
    local commaIndex = couponAndPlayer:find(",")
    if not commaIndex then
        doPlayerSendCancel(cid, "Usage: /cupomadd <player name>, <coupon name>, <percent>")
        return true
    end

    local playerName = couponAndPlayer:sub(1, commaIndex - 1):match("^%s*(.-)%s*$")  -- Nome do jogador
    local couponName = couponAndPlayer:sub(commaIndex + 1):match("^%s*(.-)%s*$")  -- Nome do cupom
    local percent = tonumber(percentStr)

    -- Verificar se o percentual é um número inteiro e está entre 0 e 50
    if not percent or percent < 0 or percent > 50 then
        doPlayerSendCancel(cid, "Percent must be an integer between 0 and 50.")
        return true
    end

    -- Verificar o comprimento do nome do cupom
    if string.len(couponName) < 3 or string.len(couponName) > 8 then
        doPlayerSendCancel(cid, "Coupon name must be between 3 and 8 characters.")
        return true
    end

    -- Verificar se o nome do cupom contém espaços
    if string.find(couponName, " ") then
        doPlayerSendCancel(cid, "Coupon name cannot contain spaces.")
        return true
    end

    -- Escapar o nome do cupom e do jogador para evitar problemas com caracteres especiais
    local escapedCouponName = db.escapeString(couponName)
    local escapedPlayerName = db.escapeString(playerName)

    -- Consultar se o jogador existe para pegar o player_id e account_id
    local playerQuery = string.format("SELECT id, account_id FROM players WHERE name = %s", escapedPlayerName)
    local playerResult = db.storeQuery(playerQuery)

    if not playerResult then
        doPlayerSendCancel(cid, "Player '" .. playerName .. "' does not exist.")
        return true
    end

    local playerId = result.getDataInt(playerResult, "id")
    local accountId = result.getDataInt(playerResult, "account_id")

    -- Verificar se o jogador já tem um cupom registrado
    local checkPlayerCouponQuery = string.format("SELECT streamer_token FROM streamers WHERE player_id = %d", playerId)
    local playerCouponResult = db.storeQuery(checkPlayerCouponQuery)

    if playerCouponResult then
        local existingCoupon = result.getDataString(playerCouponResult, "streamer_token")
        doPlayerSendCancel(cid, "Player '" .. playerName .. "' already has a coupon: '" .. existingCoupon .. "'.")
        return true
    end

    -- Verificar se o streamer_token já existe
    local checkCouponQuery = string.format("SELECT streamer_token FROM streamers WHERE streamer_token = %s", escapedCouponName)
    local couponResult = db.storeQuery(checkCouponQuery)
    if couponResult then
        doPlayerSendCancel(cid, "Coupon '" .. couponName .. "' already exists.")
        return true
    end

    -- Inserir o novo cupom na tabela streamers
    local insertQuery = string.format([[ 
        INSERT INTO streamers (name, streamer_token, notes, percent, player_id, account_id) 
        VALUES (%s, %s, '', %d, %d, %d) 
    ]], escapedPlayerName, escapedCouponName, percent, playerId, accountId)

    local result = db.executeQuery(insertQuery)
    if not result then
        doPlayerSendCancel(cid, "Error creating coupon.")
        return true
    end

    -- Mensagem de sucesso
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Coupon '" .. couponName .. "' created successfully.")
    return true
end
