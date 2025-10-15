-- Função para o Player não ficar no SQM da porta Pois buga o reset do tempo do BOss.
function processDoorInteraction(cid, item, frompos, topos)
    local playerPosBeforeTeleport = getCreaturePosition(cid)
    doTransformItem(item.uid, item.itemid + 1)

    -- Se o player já está na posição da porta, não precisa teleportar novamente
    if playerPosBeforeTeleport.x ~= topos.x or playerPosBeforeTeleport.y ~= topos.y then
        doTeleportThing(cid, topos)
    end

    -- Ajusta a posição do jogador para evitar ficar no mesmo SQM da porta
    if playerPosBeforeTeleport.y < topos.y then
        -- Jogador veio de cima, move para baixo
        doTeleportThing(cid, { x = topos.x, y = topos.y + 1, z = topos.z })
    elseif playerPosBeforeTeleport.y > topos.y then
        -- Jogador veio de baixo, move para cima
        doTeleportThing(cid, { x = topos.x, y = topos.y - 1, z = topos.z })
    end
end


function onUse(cid, item, frompos, item2, topos)
	local player_level = getPlayerLevel(cid) -- Salva o Level do player_level
	local storage = 7518153 -- Storage do Cooldown do Boss
	local bossKey = 8919 -- ID da CHAVE
	local boss_level = 150 -- Level para entrar no BOSS
	local idPorta = 1257 -- ID da porta Fechada
	local controle = 7619153 -- Storage para controlar se o player for Free e gastar a chave pra acessar o Boss
	local savedTime = getPlayerStorageValue(cid,storage)
	local espera = 20 * 3600
	
	
	if player_level >= boss_level then -- Verifica se o Player tem level para entrar no Boss
		-- if isPremium(cid) == true then -- Verifica se ele é Premium
			if os.time() - savedTime >= espera then -- Verifica se ja passou 20 horas. Caso sim ele zera o tempo de espera.
				setPlayerStorageValue(cid, storage, -1)
			end
			if getPlayerStorageValue(cid, storage) > 0 then -- Verifica se o Tempo de Cooldown ainda NÃO está zerado.
				if getPlayerItemCount(cid, bossKey) >= 1 then -- Verifica se o Player tem a chave no inventario.
					if doPlayerRemoveItem(cid, bossKey, 1) then -- Verifica se a chave FOI REMOVIDA
						doPlayerSendTextMessage(cid,22,"You used 1 Nefertum Boss Key to access, and the cooldown time has been reset.")
						if (item.itemid == idPorta) then -- Verifica se a porta está fechada
							setPlayerStorageValue(cid, storage, 0) -- Zera o Tempo de Espera para ele poder enfrentar o Boss
							doTransformItem(item.uid, item.itemid+1) -- Abre a porta
							topos = {x=topos.x, y=topos.y, z=topos.z} -- salva a posição da porta
							doTeleportThing(cid,topos) -- Puxa o player pra porta
							processDoorInteraction(cid, item, frompos, topos)
						end						
					end
				else -- Se ele tiver em Cooldown E NÃO tiver uma chave.
					doPlayerSendTextMessage(cid,22,"You need to wait for the cooldown time or have a Nefertum Boss Key.")
					doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
				end	
			else -- SE O PLAYER ESTIVER COM O CD ZERADO
				if (item.itemid == idPorta) then -- Verifica se a porta está fechada
					doTransformItem(item.uid, item.itemid+1) -- Abre a porta
					topos = {x=topos.x, y=topos.y, z=topos.z} -- salva a posição da porta
					doTeleportThing(cid,topos) -- Puxa o player pra porta
					processDoorInteraction(cid, item, frompos, topos)
				end
			end	
	else -- Se não tiver level
		doPlayerSendTextMessage(cid,22,"You need to be level 150 or higher to face this Boss.")
		doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
	end	
return true
end