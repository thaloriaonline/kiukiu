local TIME_BETWEEN_TELEPORTS = 5 -- Tempo em segundos entre teletransportes
local CONTROLE = 796463

function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
	if isMonster(cid) then
		return TRUE
	end	
	
	-- if not(isPremium(cid) == true) then	
		-- doPlayerSendCancel(cid, "You need a Premium Account to enter.")	
		-- doTeleportThing(cid, fromPosition, TRUE)
		-- doSendMagicEffect(fromPosition, CONST_ME_POFF)
		-- return true		
	-- end
	
	local lastTeleportTime = getPlayerStorageValue(cid, CONTROLE) -- Recuperando o tempo do último teleporte
    local currentTime = os.time() -- Obtendo o tempo atual em segundos    
	
	-- Verificando se passaram 5 segundos desde o último teleporte
    if lastTeleportTime and currentTime - lastTeleportTime < TIME_BETWEEN_TELEPORTS then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to wait before entering again.")
		doTeleportThing(cid, fromPosition, true)
		doSendMagicEffect(fromPosition, CONST_ME_POFF)
        return true
    end

	-- Configuração das posições das cidades (se necessário)
	local config = {
		[1]  = {possTp={x = 32373, y = 32236, z = 7},  str=16441}, -- thais
		[2]  = {possTp={x = 32959, y = 32080, z = 7},  str=16442}, -- venore
		[3]  = {possTp={x = 33195, y = 32857, z = 8},  str=16443}, -- ankrahmun
		[4]  = {possTp={x = 32599, y = 32744, z = 7},  str=16444}, -- port hope
		[5]  = {possTp={x = 31941, y = 32759, z = 7},  str=16445}, -- liberty bay
		[6]  = {possTp={x = 33210, y = 32452, z = 1},  str=16446}, -- darashia
		[7]  = {possTp={x = 31328, y = 31141, z = 5},  str=16447}, -- yalahar
		[8]  = {possTp={x = 32363, y = 31782, z = 7},  str=16448}, -- carlin
		[9]  = {possTp={x = 32648, y = 31929, z = 11}, str=16449}, -- kazordoon
		[10] = {possTp={x = 32735, y = 31633, z = 7},  str=16450}, -- abdendril
		[11] = {possTp={x = 32835, y = 31061, z = 7},  str=16451}, -- svargrond
		[12] = {possTp={x = 33219, y = 31809, z = 8},  str=16452}  -- edron
	}

	-- Posição inicial e incrementos em X e Y
	local startX, startY, startZ = 32210, 32621, 5
	local incrementX, incrementY = 35, 29  -- Incrementos nas coordenadas X e Y
	local rows, cols = 9, 40  -- Número de linhas e colunas

	-- Gerando as posições das cabines
	local pos = {}
	for y = 0, cols - 1 do
		for x = 0, rows - 1 do
			table.insert(pos, {x = startX + x * incrementX, y = startY + y * incrementY, z = startZ})
		end
	end

	for _, cabin in ipairs(pos) do
		if getTopCreature(cabin).uid < 1 then
			for array, l in ipairs(config) do
				if getTileInfo(l.possTp).creatures >= 1 then
					setPlayerStorageValue(cid, l.str, 1)
					setPlayerStorageValue(cid, CONTROLE, currentTime) -- Atualizando o tempo do último teleporte
					break
				end  
			end
			return doTeleportThing(cid, cabin) and doSendMagicEffect(cabin, CONST_ME_TELEPORT)		
		end
	end	
	
	doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'There are no training cabins available.')
	setPlayerStorageValue(cid, CONTROLE, currentTime) -- Atualizando o tempo do último teleporte
	
	return doTeleportThing(cid, fromPosition, true) and doSendMagicEffect(fromPosition, CONST_ME_POFF)
end
