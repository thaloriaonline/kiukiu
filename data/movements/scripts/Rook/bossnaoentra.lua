function onStepIn(cid, item, position, fromPosition)
	local storage = 1818154 -- Storage do Cooldown do Boss
	local controle = 1919154 -- Storage para controlar se o player for Free e gastar a chave pra acessar o Boss
	local protecao = 1919160 -- Controle de ROOK para nao puxar na porta.
	if not isPlayer(cid) then
		return true
	end

	if getPlayerLevel(cid) >= 30 then
		if isPremium(cid) == true then
			if getPlayerStorageValue(cid, storage) > 0 then -- Verifica se o Tempo de Cooldown ainda NÃO está zerado.
				doTeleportThing(cid,fromPosition)
				doPlayerSendTextMessage(cid,22,"You need a Baldor's Book to access.")			
			end		
		else -- se for FREE 
			if getPlayerStorageValue(cid,protecao) < 1 or getPlayerStorageValue(cid,protecao) == nil then
				doTeleportThing(cid,fromPosition)
				doPlayerSendTextMessage(cid,22,"You need a Baldor's Book to access.")
			end
		end
	else
		doTeleportThing(cid,fromPosition)
		doPlayerSendTextMessage(cid,22,"Only level 30 or above can enter.")
	end
	return true
end
