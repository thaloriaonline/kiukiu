-- Função para processar a Talkaction /drop
function onSay(player, words, param)
    local storageValue = getGlobalStorageValue(515110) -- Use o número 515110 como variável global

    if param == "1" then
        -- Ativar o evento
        setGlobalStorageValue(515110, 1)
        doPlayerSendTextMessage(player, MESSAGE_INFO_DESCR, "O evento de Natal foi ativado.")
    elseif param == "0" then
        -- Desativar o evento
        setGlobalStorageValue(515110, 0)
        doPlayerSendTextMessage(player, MESSAGE_INFO_DESCR, "O evento de Natal foi desativado.")
    else
        -- Verificar o estado atual do evento
        if storageValue == 1 then
            doPlayerSendTextMessage(player, MESSAGE_STATUS_CONSOLE_BLUE, "O evento de Natal está ativado.")
        else
            doPlayerSendTextMessage(player, MESSAGE_STATUS_CONSOLE_BLUE, "O evento de Natal está desativado.")
        end
    end

    return false
end
