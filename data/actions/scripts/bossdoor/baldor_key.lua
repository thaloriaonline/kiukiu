-- Função para o Player não ficar no SQM da porta Pois buga o reset do tempo do BOss.
function processDoorInteraction(cid, item, frompos, topos)
	local playerPosBeforeTeleport = getCreaturePosition(cid)
    doTransformItem(item.uid, item.itemid + 1)
    topos = { x = topos.x, y = topos.y, z = topos.z }
    doTeleportThing(cid, topos)    

    -- Verifica se a posição X do jogador é menor do que a da porta
    if playerPosBeforeTeleport.x < topos.x then
        -- Jogador veio da esquerda, mova-o para a direita
        local newPos = { x = topos.x + 1, y = topos.y, z = topos.z }
        doTeleportThing(cid, newPos)
    else
        -- Jogador veio da direita, mova-o para a esquerda
        local newPos = { x = topos.x - 1, y = topos.y, z = topos.z }
        doTeleportThing(cid, newPos)
    end
end

function onUse(cid, item, frompos, item2, topos)
	local player_level = getPlayerLevel(cid) -- Salva o Level do player_level
	local storage = 1818154 -- Storage do Cooldown do Boss
	local bossKey = 1981 -- ID da CHAVE
	local boss_level = 30 -- Level para entrar no BOSS
	local idPorta = 1223 -- ID da porta Fechada
	local controle = 1919154 -- Storage para controlar se o player for Free e gastar a chave pra acessar o Boss
	local protecao = 1919160 -- Controle de ROOK para nao puxar na porta.
	local savedTime = getPlayerStorageValue(cid,storage)
	local espera = 20 * 3600
	
	if getPlayerVocation(cid) ~= 0 then
		doPlayerSendTextMessage(cid,22,"You need to wait for the cooldown time or have a Baldor's Book.")
		doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
		return true
	end
	
	if player_level >= boss_level then -- Verifica se o Player tem level para entrar no Boss
		-- if isPremium(cid) == true then -- Verifica se ele é Premium
			if os.time() - savedTime >= espera then -- Verifica se ja passou 20 horas. Caso sim ele zera o tempo de espera.
				setPlayerStorageValue(cid, storage, -1)
			end
			if getPlayerStorageValue(cid, storage) > 0 then -- Verifica se o Tempo de Cooldown ainda NÃO está zerado.
				if getPlayerItemCount(cid, bossKey) >= 1 then -- Verifica se o Player tem a chave no inventario.
					if doPlayerRemoveItem(cid, bossKey, 1) then -- Verifica se a chave FOI REMOVIDA
						doPlayerSendTextMessage(cid,22,"You used 1 Baldor's Book to access, and the cooldown time has been reset.")
						if (item.itemid == idPorta) then -- Verifica se a porta está fechada
							setPlayerStorageValue(cid, storage, 0) -- Zera o Tempo de Espera para ele poder enfrentar o Boss
							-- doTransformItem(item.uid, item.itemid+1) -- Abre a porta
							-- topos = {x=topos.x, y=topos.y, z=topos.z} -- salva a posição da porta
							-- doTeleportThing(cid,topos) -- Puxa o player pra porta
							
							processDoorInteraction(cid, item, frompos, topos)
							
							--AJUSTAR A PROTECAO DE PUSH PA
								setPlayerStorageValue(cid, protecao, 1) -- Usada para evitar que FREE seja puxado pra dentro da sala da alavanca (usado em movements)
							
						end						
					end
				else -- Se ele tiver em Cooldown E NÃO tiver uma chave.
					doPlayerSendTextMessage(cid,22,"You need to wait for the cooldown time or have a Baldor's Book.")
					doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
				end	
			else -- SE O PLAYER ESTIVER COM O CD ZERADO
				if (item.itemid == idPorta) then -- Verifica se a porta está fechada
					-- doTransformItem(item.uid, item.itemid+1) -- Abre a porta
					-- topos = {x=topos.x, y=topos.y, z=topos.z} -- salva a posição da porta
					-- doTeleportThing(cid,topos) -- Puxa o player pra porta
					processDoorInteraction(cid, item, frompos, topos)
				end
			end			
		-- else -- SE ELE FOR FREE
			-- if getPlayerStorageValue(cid,controle) < 1 or getPlayerStorageValue(cid,controle) == nil then -- Controle para quando o FREE usar a chave, poder entrar e sair da sala da alavanca
				-- if getPlayerItemCount(cid, bossKey) >= 1 then -- Verifica se o Player tem a chave no inventario.
					-- if doPlayerRemoveItem(cid, bossKey, 1) then -- Verifica se a chave FOI REMOVIDA
						-- doPlayerSendTextMessage(cid,22,"You used 1 Baldor's Book to access, and the cooldown time has been reset.")
						-- if (item.itemid == idPorta) then -- Verifica se a porta está fechada
							-- setPlayerStorageValue(cid, storage, 0) -- Zera o Tempo de Espera para ele poder enfrentar o Boss
							-- setPlayerStorageValue(cid, controle, 1) -- Zera o Tempo de Espera para ele poder enfrentar o Boss
							-- setPlayerStorageValue(cid, protecao, 1) -- Usada para evitar que FREE seja puxado pra dentro da sala da alavanca (usado em movements)
							-- --doTransformItem(item.uid, item.itemid+1) -- Abre a porta
							-- --topos = {x=topos.x, y=topos.y, z=topos.z} -- salva a posição da porta
							-- --doTeleportThing(cid,topos) -- Puxa o player pra porta
							-- processDoorInteraction(cid, item, frompos, topos)
						-- end						
					-- end
				-- else -- Se ele tiver em Cooldown E NÃO tiver uma chave.
					-- doPlayerSendTextMessage(cid,22,"You need to have a Baldor's Book to face this Boss.")
					-- doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
				-- end
			-- else -- Se ele ja tiver usado a chave vai poder entrar e Sair da portar (Vou colocar pra zerar o Valor do Storage quando ele entrar lá no boss.
				-- if (item.itemid == idPorta) then -- Verifica se a porta está fechada
					-- -- doTransformItem(item.uid, item.itemid+1) -- Abre a porta
					-- -- topos = {x=topos.x, y=topos.y, z=topos.z} -- salva a posição da porta
					-- -- doTeleportThing(cid,topos) -- Puxa o player pra porta
					-- processDoorInteraction(cid, item, frompos, topos)
				-- end	
			-- end
		-- end		
	else -- Se não tiver level
		doPlayerSendTextMessage(cid,22,"You need to be level 30 or higher to face this Boss.")
		doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
	end	
return true
end