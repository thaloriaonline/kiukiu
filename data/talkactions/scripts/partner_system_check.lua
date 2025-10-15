function onSay(cid, words, param)
    if param == "" then
        doPlayerSendCancel(cid, "Usage: /checkptr <player name>")
        return true
    end

    -- Escapar o nome do jogador para evitar problemas com caracteres especiais
    local playerName = db.escapeString(param)

    -- Consultar as informacoes do jogador na tabela partiner_system
    local checkQuery = string.format("SELECT Pegou_Reward, Valor_Vendido, Valor_Resgate, Data_Ultimo_Resgate, Qtd_Resg_Feitos, Total_Resgatado FROM partiner_system WHERE Player_name = %s", playerName)
    -- print("Executing SQL: " .. checkQuery)  -- Log da consulta

    local checkResult = db.storeQuery(checkQuery)
    if not checkResult then
        doPlayerSendCancel(cid, "Player '" .. param .. "' is not in the partner system.")
        return true
    end

    -- Pegar os dados do jogador
    local pegouReward = result.getDataInt(checkResult, "Pegou_Reward")
    local valorVendido = result.getDataInt(checkResult, "Valor_Vendido")
    local valorResgate = result.getDataInt(checkResult, "Valor_Resgate")
    local dataUltimoResgate = result.getDataString(checkResult, "Data_Ultimo_Resgate")
    local qtdResgFeitos = result.getDataInt(checkResult, "Qtd_Resg_Feitos")
	local totalResgatado = result.getDataInt(checkResult, "Total_Resgatado")

    -- Formatar as informacoes
    local pegouRewardText = (pegouReward == 1) and "Sim" or "Nao"
    local valorVendidoText = (valorVendido and valorVendido > 0) and string.format("R$ %.2f", valorVendido) or "R$ 0,00"
    local valorResgateText = (valorResgate and valorResgate > 0) and tostring(valorResgate) or "0"
    local dataUltimoResgateText = (dataUltimoResgate and dataUltimoResgate ~= "") and dataUltimoResgate or "Vazio"

    -- Montar a mensagem final
    local message = string.format([[
        Verificacao:
        Nome: %s
        Pegou_Reward: %s
        Valor_Vendido: %s
        Valor_Resgate: %s
        Data_Ultimo_Resgate: %s
        Qtd_Resg_Feitos: %d
		Total_Resgatado: %s
    ]], param, pegouRewardText, valorVendidoText, valorResgateText, dataUltimoResgateText, qtdResgFeitos, totalResgatado)

    -- Enviar mensagem ao jogador
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, message)
    return true
end
