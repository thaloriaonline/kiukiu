BossOC = {
	global_storages = {
		serial = "OC_Serial", -- storage global do serial
	},

	action_ids = {
		lever = 12992, -- action id da alavanca
		chest = 12982, -- action id do bau
		arvore = 13192, -- action id da arvore
	},

	death_event = "BossOCDeath", -- nome do evento de death do creaturescripts
	min_players = 1, -- minimo de jogadores para poder ir
	time_limit = 15, -- limite de tempo em minutos

	exit_position = {x = 33021, y = 31854, z = 9}, -- posição de saida

	places = {
		boss_room = {
			-- sala do boss
			destination = {x = 33061, y = 31873, z = 9}, -- posição do destino (onde boss é criado)
			lacaio1 = {x = 32998, y = 31897, z = 9}, -- posição do destino (onde o lacaio é criado)
			lacaio2 = {x = 33009, y = 31873, z = 9}, -- posição do destino (onde o lacaio é criado)
			lacaio3 = {x = 33015, y = 31899, z = 9}, -- posição do destino (onde o lacaio é criado)
			lacaio4 = {x = 33034, y = 31888, z = 9}, -- posição do destino (onde o lacaio é criado)			
			lacaio5 = {x = 32997, y = 31894, z = 9}, -- posição do destino (onde o lacaio é criado)
			lacaio6 = {x = 32997, y = 31884, z = 9}, -- posição do destino (onde o lacaio é criado)
			lacaio7 = {x = 33006, y = 31874, z = 9}, -- posição do destino (onde o lacaio é criado)			
			lacaio8 = {x = 33014, y = 31877, z = 9}, -- posição do destino (onde o lacaio é criado)
			lacaio9 = {x = 33019, y = 31888, z = 9}, -- posição do destino (onde o lacaio é criado)
			lacaio10 = {x = 33015, y = 31896, z = 9}, -- posição do destino (onde o lacaio é criado)			
			lacaio11 = {x = 33017, y = 31904, z = 9}, -- posição do destino (onde o lacaio é criado)
			lacaio12 = {x = 33029, y = 31903, z = 9}, -- posição do destino (onde o lacaio é criado)
			lacaio13 = {x = 33033, y = 31893, z = 9}, -- posição do destino (onde o lacaio é criado)
			area = {from = {x = 32972, y = 31863, z = 9}, to = {x = 33084, y = 31944, z = 9}} -- area
		},
		reward_room = {
			-- sala de recompensa
			destination = {x = 33072, y = 31933, z = 9}, -- posição do destino (onde os players vão)
			area = {from = {x = 33089, y = 31906, z = 9}, to = {x = 33102, y = 31929, z = 9}} -- area
		},
	},

	tiles = {
		-- posição do piso e destino
		{position = {x = 33033, y = 31854, z = 9}, destination = {x = 32991, y = 31903, z = 9}},
		{position = {x = 33032, y = 31854, z = 9}, destination = {x = 32990, y = 31903, z = 9}},
		{position = {x = 33031, y = 31854, z = 9}, destination = {x = 32990, y = 31904, z = 9}},
		{position = {x = 33030, y = 31854, z = 9}, destination = {x = 32991, y = 31904, z = 9}},
		{position = {x = 33029, y = 31854, z = 9}, destination = {x = 32990, y = 31905, z = 9}}
	},

	items_needed = 1818153,
	free_controle = 1919153,
	-- {
		-- items necessario para poder entrar
		-- {id = 8521, count = 1}
	-- },

	bosses = {
		-- nome do boss e chance de aparecer (em caso de todas as chances falharem-
		-- os bosses com a maior chance serão escolhidos)
		{name = "Grimuth", chance = 100},
		-- {name = "Deepling Kratos", chance = 33.33},
		-- {name = "Orc Kingzord", chance = 33.33},
		-- {name = "Giantess Strongspider", chance = 33.33},
	},

	rewards = {
		-- recompensas que podem vir ao pegar o bau
		{id = "8733", count = {1, 1}, chance = 25}, -- Fire Bomb Backpack -
		{id = "8732", count = {1, 1}, chance = 25}, -- Desintegrate Backpack -
		{id = "8730", count = {1, 1}, chance = 25}, -- Destroy Backpack -
		{id = "8728", count = {1, 1}, chance = 25}, -- Magic Wall Backpack -	
		{id = "2470", count = {1, 1}, chance = 10}, -- Golden Legs -
		{id = "2492", count = {1, 1}, chance = 10}, -- Dragon Scale Mail -
		{id = "2195", count = {1, 1}, chance = 10}, -- Boots of Haste -
		{id = "2160", count = {1, 4}, chance = 100}, -- 1 a 4 Crystal coin -
		{id = "8554", count = {1, 1}, chance = 1}, -- 50% exp Scroll 1h -
		{id = "8537", count = {1, 1}, chance = 1}, -- Casino Coin -
		{id = "8756", count = {1, 1}, chance = 1}, -- azrakpiercer -
		{id = "8755", count = {1, 1}, chance = 1}, -- azrak wrathful smasher -
		{id = "8754", count = {1, 1}, chance = 1}, -- azrak furyblade -
		{id = "8753", count = {1, 1}, chance = 1}, -- azrak precision bow -
		{id = "8752", count = {1, 1}, chance = 1}, -- azrak waraxe -
		{id = "8750", count = {1, 1}, chance = 5}, -- azrak backpack -
		{id = "8538", count = {1, 3}, chance = 200}, -- 1x Boss Token
	},

	messages = {
		ON_ENTER = {"Time limit to kill the boss: %s.", MESSAGE_EVENT_ADVANCE},
		ON_KILL = {"Congratulations, you managed to defeat the boss! You can get the reward from the chest.", MESSAGE_EVENT_ADVANCE},
		BAD_LUCK = {"You didn't get any items, better luck next time...", MESSAGE_EVENT_ADVANCE},
		GAIN_REWARD = {"You won %s.", MESSAGE_EVENT_ADVANCE},
		MUST_BE_IN_TILE = {"You need to be on the floor.", MESSAGE_STATUS_SMALL},
		NOT_ENOUGH_PLAYERS = {"Must have at least %d player%s.", MESSAGE_STATUS_SMALL},
		BOSS_IS_BUSY = {"There are players doing the boss, wait a while.", MESSAGE_STATUS_SMALL},
		PLAYERS_NEED_ITEM = {"All players must have %s.", MESSAGE_EVENT_ADVANCE},
		TIME_OUT = {"Time ran out... More luck next time.", MESSAGE_EVENT_ADVANCE},
		PLAYERS_NEED_COOLDOWN = {"You are still on cooldown. Time left: %s", MESSAGE_EVENT_ADVANCE},
	}
}

-- do
	-- local str = ""
	-- for i = 1, #BossOC.items_needed do
		-- local item = BossOC.items_needed[i]
		-- local itemInfo = getItemInfo(item.id)
		-- str = str .. item.count .. " " .. (itemInfo and (item.count > 1 and itemInfo.plural or itemInfo.name) or "UNK_ITEM") .. ", "
	-- end

	-- BossOC.items_description = (str:sub(1, #str - 2):gsub("(.+), ", "%1 e ", 1))
-- end

math.randomseed(os.mtime())

function BossOC:genSerial()
	local serial = "S"
	for _ = 1, 11 do
		local bytechar = math.random(33, 126)
		if (bytechar == 92 --[[ "\" char ]]) then
			bytechar = 47 -- "/" char
		end

		serial = serial .. string.char(bytechar)
	end

	doSetStorage(self.serial_storage, serial)
	return serial
end

function BossOC:getSerial()
	return getStorage(self.serial_storage)
end

function BossOC:getSpectators(place, getPlayers, getMonsters)
	local t = self.places[place]
	if (not t) then
		error("Place '" .. tostring(place) .. "' does not exists.")
	end

	local creatures = {}
	if (not getPlayers and not getMonsters) then
		return creatures
	end

	local rangeX = math.ceil((t.area.to.x - t.area.from.x) / 2)
	local rangeY = math.ceil((t.area.to.y - t.area.from.y) / 2)
	local center = {x = t.area.from.x + rangeX, y = t.area.from.y + rangeY}
	for floor = t.area.from.z, t.area.to.z do
		center.z = floor
		local spectators = getSpectators(center, rangeX, rangeY, false)
		if (spectators) then
			for i = 1, #spectators do
				local cid = spectators[i]
				if ((getPlayers == true and isPlayer(cid))
					or (getMonsters == true and isMonster(cid))) then
					creatures[#creatures + 1] = cid
				end
			end
		end
	end
	return creatures
end

function BossOC:getRandomBoss()
	local chance = nil
	local highestChance = nil

	local bosses = {}
	local highestBosses = {}

	local rand = math.random(1, 10000)
	for i = 1, #self.bosses do
		local boss = self.bosses[i]
		local bossChance = boss.chance * 100
		if (bossChance >= rand) then
			if (not chance) then
				chance = bossChance
			end

			if (bossChance < chance) then
				chance = bossChance
				bosses = {boss.name}

			elseif (bossChance == chance) then
				bosses[#bosses + 1] = boss.name
			end
		end

		if (not highestChance) then
			highestChance = bossChance
		end

		if (bossChance > highestChance) then
			highestChance = bossChance
			highestBosses = {boss.name}

		elseif (bossChance == highestChance) then
			highestBosses[#highestBosses + 1] = boss.name
		end
	end

	if (#bosses ~= 0) then
		return bosses[math.random(1, #bosses)]

	elseif (#highestBosses ~= 0) then
		return highestBosses[math.random(1, #highestBosses)]
	end

	-- isso não deveria acontecer
	error("There is no boss to select...")
end

function BossOC:createBoss(name, name1)
	local boss = doCreateMonster(name, self.places.boss_room.destination, true)
	local lacaio1 = doCreateMonster("Fire Guard", self.places.boss_room.lacaio1, false)
	local lacaio2 = doCreateMonster("Fire Guard", self.places.boss_room.lacaio2, false)
	local lacaio3 = doCreateMonster("Fire Guard", self.places.boss_room.lacaio3, false)
	local lacaio4 = doCreateMonster("Fire Guard", self.places.boss_room.lacaio4, false)	
	local lacaio5 = doCreateMonster("Fire Elemental Guard", self.places.boss_room.lacaio5, false)
	local lacaio6 = doCreateMonster("Fire Elemental Guard", self.places.boss_room.lacaio6, false)
	local lacaio7 = doCreateMonster("Fire Elemental Guard", self.places.boss_room.lacaio7, false)
	local lacaio8 = doCreateMonster("Fire Elemental Guard", self.places.boss_room.lacaio8, false)
	local lacaio9 = doCreateMonster("Fire Elemental Guard", self.places.boss_room.lacaio9, false)
	local lacaio10 = doCreateMonster("Fire Elemental Guard", self.places.boss_room.lacaio10, false)
	local lacaio11 = doCreateMonster("Fire Elemental Guard", self.places.boss_room.lacaio11, false)
	local lacaio12 = doCreateMonster("Fire Elemental Guard", self.places.boss_room.lacaio12, false)
	local lacaio13 = doCreateMonster("Fire Elemental Guard", self.places.boss_room.lacaio13, false)
	if (type(boss) ~= "number") then
		boss = doCreateMonster(name, self.places.boss_room.destination, false, true)
		if (type(boss) ~= "number") then
			error("Could not create boss '" .. tostring(name) .. "'.")
		end
	end

	registerCreatureEvent(boss, self.death_event)
end

function BossOC:timeOut()
	local creatures = self:getSpectators("boss_room", true, true)
	for i = 1, #creatures do
		local cid = creatures[i]
		if (isPlayer(cid)) then
			doTeleportThing(cid, self.exit_position, false)
			setGlobalStorageValue(251884, 0)
			doPlayerSendTextMessage(cid, self.messages.TIME_OUT[2], self.messages.TIME_OUT[1])
		elseif (isMonster(cid)) then
			doRemoveCreature(cid)
			setGlobalStorageValue(251884, 0)
		end
	end
end

-- CALLBACKS
function BossOC:onUse(cid, item, fromPosition, itemEx, toPosition, isHotkey)
	-- Alavanca
	if (item.actionid == self.action_ids.lever) then
		local isInTile = false
		local tilePlayers = {}
		for i = 1, #self.tiles do
			local tile = self.tiles[i]
			local topCreature = getTopCreature(tile.position)
			if (topCreature.uid ~= 0 and isPlayer(topCreature.uid)) then
				tilePlayers[#tilePlayers + 1] = {id = topCreature.uid, t = tile}
				if (topCreature.uid == cid) then
					isInTile = true
				end
			end
		end

		if (not isInTile) then
			doPlayerSendTextMessage(cid, self.messages.MUST_BE_IN_TILE[2], self.messages.MUST_BE_IN_TILE[1])
			doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
			return true
		end
		
		local lastClickTime = self.lastLeverClickTime or 0
		local currentTime = os.time()
		local delay = 2 -- Tempo de espera em segundos

		if currentTime - lastClickTime < delay then
			-- Se não passaram 2 segundos, informe o jogador e retorne true
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You must wait 2 seconds to pull the lever again.")
			doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
			return true
		end

		-- Se passaram pelo menos 2 segundos desde o último clique, prossiga
		self.lastLeverClickTime = currentTime -- Atualize o tempo do último clique
		
		if (#tilePlayers < self.min_players) then
			doPlayerSendTextMessage(cid,
				self.messages.NOT_ENOUGH_PLAYERS[2],
				self.messages.NOT_ENOUGH_PLAYERS[1]:format(self.min_players, self.min_players > 1 and "es" or "")
			)
			doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
			return true
		end

		local roomPlayers = self:getSpectators("boss_room", true, false)
		if (#roomPlayers ~= 0) then
			doPlayerSendTextMessage(cid, self.messages.BOSS_IS_BUSY[2], self.messages.BOSS_IS_BUSY[1])
			doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
			return true
		end

		-- NOVO WILL 1 
		local currentTime = os.time()
		local canEnter = true  -- Assume que os jogadores podem entrar
		local cooldownPlayers = {}  -- Tabela para rastrear jogadores em cooldown
		local cooldownTime = 20 * 3600 -- Tempo de Cooldown - 20 * 3600 é igual a 20 horas - Caso queira testar 2 * 60 -- Tempo de Cooldown - 2 minutos

		for i = 1, #tilePlayers do
			local t = tilePlayers[i]
			local lastEntryTime = getPlayerStorageValue(t.id, self.items_needed)

			if lastEntryTime and (currentTime - lastEntryTime < cooldownTime) then
				-- O jogador não pode entrar porque não se passaram 20 horas desde a última entrada
				canEnter = false  -- Define como falso se algum jogador não puder entrar
				
				-- Calcula o tempo restante em horas, minutos e segundos
				local remainingTime = (cooldownTime - (currentTime - lastEntryTime))
				local hours = math.floor(remainingTime / 3600)
				remainingTime = remainingTime - (hours * 3600)
				local minutes = math.floor(remainingTime / 60)
				local seconds = remainingTime % 60
				
				-- Adiciona o jogador à tabela de jogadores em cooldown
				cooldownPlayers[#cooldownPlayers + 1] = {name = getPlayerName(t.id), hours = hours, minutes = minutes, seconds = seconds}
			end
		end
		
		-- Verifica se algum jogador está em cooldown e exibe a mensagem adequada
		if not canEnter and #cooldownPlayers > 0 then
			local message = "Players on Cooldown:\n"
			for i = 1, #cooldownPlayers do
				local player = cooldownPlayers[i]
				message = message .. player.name .. " - Time: " .. player.hours .. " hours " .. player.minutes .. " minutes e " .. player.seconds .. " seconds\n"
			end

			-- Exibe a mensagem para todos os jogadores em cooldown, exceto o jogador que puxou a alavanca
			for i = 1, #tilePlayers do
				local t = tilePlayers[i]
				local lastEntryTime = getPlayerStorageValue(t.id, self.items_needed)
				if lastEntryTime and (currentTime - lastEntryTime < cooldownTime) then
					-- Verifica se o jogador não é o que puxou a alavanca
					if t.id ~= cid then
						doSendMagicEffect(getThingPosition(t.id), CONST_ME_POFF)
						doPlayerSendTextMessage(t.id, self.messages.PLAYERS_NEED_COOLDOWN[2], message)
					end
				end
			end

			-- Exibe a mensagem para o jogador que puxou a alavanca, mesmo que ele não tenha cooldown
			local leverPlayer = Player(cid) -- Substitua "cid" pela variável que armazena o ID do jogador que puxou a alavanca
			if leverPlayer then
				doSendMagicEffect(getThingPosition(leverPlayer:getId()), CONST_ME_POFF)
				doPlayerSendTextMessage(leverPlayer:getId(), self.messages.PLAYERS_NEED_COOLDOWN[2], message)
			end

			canEnter = false
		end

		-- tudo parece OK, vamos remover os items, teleportar os players e colocar o boss
		local roomMonsters = self:getSpectators("boss_room", false, true)
		for i = 1, #roomMonsters do
			-- só para ter certeza...
			local creature = roomMonsters[i]
			if isCreature(creature) then
				doRemoveCreature(creature)
			end
			-- if doRemoveCreature(roomMonsters[i]) then
			-- end
		end

		if canEnter then
			-- Todos os jogadores podem entrar, execute a lógica de entrada aqui
			for i = 1, #tilePlayers do
				local t = tilePlayers[i]

				-- Verifique se o jogador tem o Storage necessário ou se é a primeira vez que ele entra
				local hasPermission = getPlayerStorageValue(t.id, self.items_needed) or true

				if hasPermission then
					-- O jogador tem o Storage necessário ou é a primeira vez que ele entra, você pode adicionar o restante da lógica de entrada aqui
					-- Por exemplo, teletransportá-los e exibir uma mensagem
					doTeleportThing(t.id, t.t.destination, false)
					doPlayerSendTextMessage(t.id,
						self.messages.ON_ENTER[2],
						self.messages.ON_ENTER[1]:format(self.time_limit .. " minutos" .. (self.time_limit > 1 and "s" or ""))
					)

					-- Defina o tempo de entrada atual no Storage
					setPlayerStorageValue(t.id, self.items_needed, os.time())
					if isPremium(t.id) == false then -- Esse trecho é para quando o Player Free Entrar no Boss, não poder mais abrir a porta só se usar outra chave;.
						setPlayerStorageValue(t.id, self.free_controle, 0)
					end
				end
			end
		end

		self:createBoss(self:getRandomBoss())

		local serial = self:genSerial()
		addEvent(function()
			if (self:getSerial() == serial) then
				self:timeOut()
			end
		end, self.time_limit * 60000)

	-- Baú
	elseif (item.actionid == self.action_ids.chest) then
		local rewardedItems = {}
		for i = 1, #self.rewards do
			local reward = self.rewards[i]
			local count = math.random(reward.count[1], reward.count[2])
			if (count > 0 and (reward.chance * 100) >= math.random(1, 20000)) then
				rewardedItems[#rewardedItems + 1] = {id = reward.id, count = count}
			end
		end
		local storageValue = getPlayerStorageValue(cid, 748591)

		if storageValue == nil or storageValue < 3 then
			setPlayerStorageValue(cid, 748591, 3)
		end
		doTeleportThing(cid, self.exit_position, false)
		if (#rewardedItems ~= 0) then
			local str = ""
			for i = 1, #rewardedItems do
				local reward = rewardedItems[i]
				doPlayerAddItem(cid, reward.id, reward.count, true)

				local itemInfo = getItemInfo(reward.id)
				str = str .. reward.count .. " " .. (itemInfo and (reward.count > 1 and itemInfo.plural or itemInfo.name) or "UNK_ITEM") .. ", "
			end

			str = (str:sub(1, #str - 2):gsub("(.+), ", "%1 e ", 1))
			doPlayerSendTextMessage(cid,
				self.messages.GAIN_REWARD[2],
				self.messages.GAIN_REWARD[1]:format(str)
			)
		else
			doPlayerSendTextMessage(cid, self.messages.BAD_LUCK[2], self.messages.BAD_LUCK[1])
		end
	end
	return true
end

function BossOC:onDeath(cid, corpse, deathList)		
	local creatures = self:getSpectators("boss_room", true, true)
	setGlobalStorageValue(251884, 0)
	for i = 1, #creatures do
		local id = creatures[i]		
		if (isPlayer(id)) then
			doTeleportThing(id, self.places.reward_room.destination, false)
			doPlayerSendTextMessage(id, self.messages.ON_KILL[2], self.messages.ON_KILL[1])
		elseif (isMonster(id)) then
			doRemoveCreature(id)
		end
	end
	return true
end
