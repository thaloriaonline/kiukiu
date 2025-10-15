function onSay(cid, words, param)
    local pos = getCreaturePosition(cid)
    local colorId = tonumber(param)

    -- Verifica se o parâmetro é um número e se está entre 1 e 255
    if colorId and colorId >= 1 and colorId <= 255 then
        addEvent(doSendAnimatedText, 100, pos, "CHECK", colorId)
    else
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Por favor, use um ID de cor válido (1-255).")
    end

    return true
end
