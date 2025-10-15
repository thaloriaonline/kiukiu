-------------------------------------------
-- | Script: Cassino - Roleta de items | --
-- | Author: Feeh                                | --
-- | Test: OTX, TFS 0.4                         | --
-------------------------------------------
local config = {
    effect = 43, -- efeito em cima do jogador
    effectReward = 41, -- efeito em cima do premio
    effectLever = 32, -- efeito em cima da alavanca
    eventCoin = 8537, -- valor para jogar
    qtdCoin = 1, -- quantidade do coin para jogar.
    lose = false, -- se ira ter a opção de não ganhar nada
    itemLose = 2129, -- id do item que representara a perca (Obs: não se esqueça de adiciona-lo a lista de items)
    effectLose = 29, -- efeito em cima do premio quando perder
    exhaustion = 2.0, -- Segundos de exaust
    storage = 123111, -- Storage do exaust
    used = 2, -- Tempo da duração da roleta
    used_storage = 23112, -- Storage pra verificar se a roleta esta sendo usada
    used = 2,
    poss = {
        [1] = {x = 32122, y = 32294, z = 5}, -- Coloque a coordenada da POS1 no Map Editor
        [2] = {x = 32123, y = 32294, z = 5}, -- Coloque a coordenada da POS2 no Map Editor
        [3] = {x = 32124, y = 32294, z = 5}, -- Coloque a coordenada da POS3 no Map Editor 
        [4] = {x = 32125, y = 32294, z = 5}, -- Coloque a coordenada da POS4 no Map Editor - local do premio
        [5] = {x = 32126, y = 32294, z = 5}, -- Coloque a coordenada da POS5 no Map Editor
		[6] = {x = 32127, y = 32294, z = 5}, -- Coloque a coordenada da POS5 no Map Editor
		[7] = {x = 32128, y = 32294, z = 5}  -- Coloque a coordenada da POS5 no Map Editor
    },
    items = { -- id = id do item - chance = chance de aparecer o item - count = a quantidade de item que a pessoa ira ganhar
        [1] = {id = 8718, chance = 35, count = 1}, --OK key ring *
		[2] = {id = 8515, chance = 3, count = 1}, --OK rashid postman scroll *
		[3] = {id = 8513, chance = 3, count = 1}, --OK green djinn scroll *
		[4] = {id = 5787, chance = 10, count = 1}, --OK backpack of mana -
        [5] = {id = 5786, chance = 10, count = 1}, --OK backpack of sky *
        [6] = {id = 8748, chance = 10, count = 1}, --OK nike backpack *
        [7] = {id = 8313, chance = 15, count = 1}, --OK santa backpack *		
        [8] = {id = 8806, chance = 15, count = 1}, --OK Tibao Multitool *		
        [9] = {id = 8813, chance = 15, count = 1}, --OK Full Bless Sphere *		
        [10] = {id = 8787, chance = 5, count = 1}, --OK Tibao Bag *		
        [11] = {id = 2173, chance = 10, count = 1}, --OK  amulet of loss *
        [12] = {id = 8519, chance = 30, count = 1}, --OK Boss Key Falkor *		
		[13] = {id = 8801, chance = 1, count = 1}, --OK Loot note *		
		[14] = {id = 8670, chance = 2, count = 1}, --OK Red Skull Remover *
		[15] = {id = 5772, chance = 2, count = 1}, --OK Tibao Ring *
		[16] = {id = 8095, chance = 2, count = 1}, --OK Tibao Boots *
		[17] = {id = 8561, chance = 5, count = 1}, --OK Beggar outfit *
		[18] = {id = 8560, chance = 5, count = 1}, --OK Wizzard Outfit -
		[19] = {id = 8565, chance = 5, count = 1}, --OK Nightmare Outfit -
		[20] = {id = 8327, chance = 5, count = 1}, --OK Oriental outfit *
		[21] = {id = 8328, chance = 5, count = 1}, --OK Druid Outfit -
		[22] = {id = 8330, chance = 5, count = 1}, --OK new citizen outfit *
		[23] = {id = 8329, chance = 5, count = 1}, --OK assassin outfit *
		[24] = {id = 8559, chance = 5, count = 1}, --OK barbarian outfit *
		[25] = {id = 8558, chance = 5, count = 1}, --OK new warrior outfit *
		[26] = {id = 8557, chance = 5, count = 1}, --OK new nobleman outfit *
		[27] = {id = 8556, chance = 5, count = 1}, --OK new knight oufit *
		[28] = {id = 2504, chance = 1, count = 1}, --OK dwarven legs *
		[29] = {id = 8577, chance = 5, count = 1}, --OK elementalist Outfit -
		[30] = {id = 8572, chance = 5, count = 1}, --OK afflicted outfit -
		[31] = {id = 2496, chance = 1, count = 1}, --OK horned helmet *
		[32] = {id = 2471, chance = 1, count = 1}, --OK golden helmet	*	
		[33] = {id = 2469, chance = 1, count = 1}, --OK dragon scale legs *
		[34] = {id = 2523, chance = 1, count = 1}, --OK blessed shield *
		[35] = {id = 2474, chance = 1, count = 1}, --OK winged helmet *
		[36] = {id = 8725, chance = 3, count = 1}, --OK Tibao Amulet - all *
		[37] = {id = 8520, chance = 15, count = 1}, --OK Boss Key Devil Vorga *
		[38] = {id = 8514, chance = 3, count = 1}, --OK blue djinn Vorga *
		[39] = {id = 8814, chance = 3, count = 1}, --OK avar tar Book -
		[40] = {id = 8540, chance = 15, count = 5}, --OK ticket casino -
		[41] = {id = 8537, chance = 5, count = 1}, --OK cassino coin -
		[42] = {id = 8555, chance = 3, count = 1}, -- OK 25% exp scroll -
		[43] = {id = 8716, chance = 1, count = 1}, --OK Devileye *
		[44] = {id = 2408, chance = 1, count = 1}, --OK Warlord Sword *
		[45] = {id = 8717, chance = 1, count = 1}, --OK Epirus Bow *
		[46] = {id = 8715, chance = 1, count = 1}, --OK Hammer *
		[47] = {id = 2415, chance = 1, count = 1}, --OK Axe *		
		[48] = {id = 8553, chance = 5, count = 1}, --OK new hunter oufit -
		[49] = {id = 8570, chance = 5, count = 1}, --OK wayfarer oufit -
		[50] = {id = 8571, chance = 5, count = 1}, --OK yalaharian oufit -
		[51] = {id = 8573, chance = 5, count = 1}, --OK champion oufit -
		[52] = {id = 8574, chance = 5, count = 1}, --OK chaos acolyte oufit -
		[53] = {id = 8576, chance = 5, count = 1}, --OK death herald oufit -
		[54] = {id = 8578, chance = 5, count = 1}, --OK entrepreneur oufit -
		[55] = {id = 8580, chance = 5, count = 1}, --OK grove keeper oufit -
		[56] = {id = 8581, chance = 5, count = 1}, --OK herbalist oufit -
		[57] = {id = 8583, chance = 5, count = 1}, --OK lupine oufit -
		[58] = {id = 8586, chance = 5, count = 1}, --OK spirit caller oufit -
		[59] = {id = 2646, chance = 2, count = 1}, --OK Golden Boots *
		[60] = {id = 5806, chance = 2, count = 1}, --OK Ferumbras Hat *
		[61] = {id = 8325, chance = 2, count = 1}, --OK Golden Outfit Dool *
		[62] = {id = 8815, chance = 2, count = 1}, --OK Gold Converter *
		[63] = {id = 8066, chance = 5, count = 1}, --OK Rare Blacksmith Hammer *
		[64] = {id = 8919, chance = 5, count = 1} --OK Nefertum Boss Key 1x -
    }
}
 
local slot1, slot2, slot3, slot4, slot5, slot6, slot7
 
local function cleanTile(item, i)
    doCleanTile(config.poss[i], true)
    doCreateItem(item, 1, config.poss[i])
end
 
local function raffle(item)
	if slot6 ~= nil then
        slot7 = slot6
        cleanTile(2613, 7)
        doCreateItem(slot7.id, slot7.count, config.poss[7])
    end
	if slot5 ~= nil then
        slot6 = slot5
        cleanTile(2619, 6)
        doCreateItem(slot6.id, slot6.count, config.poss[6])
    end
    if slot4 ~= nil then
        slot5 = slot4
        cleanTile(2617, 5)
        doCreateItem(slot5.id, slot5.count, config.poss[5])
    end
    if slot3 ~= nil then
        slot4 = slot3
        cleanTile(1485, 4)
        doCreateItem(slot4.id, slot4.count, config.poss[4])
    end
    if slot2 ~= nil then
        slot3 = slot2
        cleanTile(2613, 3)
        doCreateItem(slot3.id, slot3.count, config.poss[3])
    end
    if slot1 ~= nil then
        slot2 = slot1
        cleanTile(2619, 2)
        doCreateItem(slot2.id, slot2.count, config.poss[2])
    end
    slot1 = {id = item.id, count = item.count}
    cleanTile(2617, 1)
    doCreateItem(slot1.id, slot1.count, config.poss[1])
	end
	
 
local function result(uid)
    if isPlayer(uid) then
        if config.lose and slot4.id == config.itemLose then
            doSendMagicEffect(getCreaturePosition(uid), CONST_ME_POFF)
            doSendMagicEffect(config.poss[4], config.effectLose)
            doPlayerSendTextMessage(uid, MESSAGE_STATUS_CONSOLE_BLUE,
                                    "[ROULETTE] What bad luck, try again!")
        else
            doSendMagicEffect(getCreaturePosition(uid), config.effect)
            doSendMagicEffect(config.poss[4], config.effectReward)
			-- Salva o nome do item
			local itemName = getItemNameById(slot4.id)

			-- Salva a chance do item
			-- local itemChance = 0
			-- for _, item in pairs(config.items) do
				-- if item.id == slot4.id then
					-- itemChance = item.chance
					-- break
				-- end
			-- end

			--Verifica se a chance do item é menor ou igual a 1
			-- if itemChance <= 1 then
				--Notifica todos os jogadores
				-- local playerName = getCreatureName(uid)
				-- local message = "[ROULETTE] Player " .. playerName .. " won " .. slot4.count .. " " .. itemName .. "! Congratulations!"
				-- doBroadcastMessage(message, MESSAGE_INFO_DESCR)
			-- else
				--Notifica apenas o jogador que ganhou o item
				-- doPlayerSendTextMessage(uid, MESSAGE_STATUS_CONSOLE_BLUE,
										-- "[ROULETTE] You won " .. slot4.count .. " " .. itemName .. ". Congratulations!")
			-- end
			doPlayerSendTextMessage(uid, MESSAGE_STATUS_CONSOLE_BLUE,
										"[ROULETTE] You won " .. slot4.count .. " " .. itemName .. ". Congratulations!")
			doPlayerAddItem(uid, slot4.id, slot4.count)
        end
    end
end
 
function onUse(cid, item, pos, itemEx, posEx, fromPosition)
    if item.itemid == 1945 then doTransformItem(item.uid, item.itemid + 1) end
    if item.itemid == 1946 then doTransformItem(item.uid, item.itemid - 1) end
	
	if getPlayerFreeCap(cid) < 200 then
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, 
            "[ROULETTE] You must have at least 200 free CAP to use the roulette.")
        return false
    end
 
    if getGlobalStorageValue(config.used_storage) <= os.time() then
        if not exhaustion.check(cid, config.storage) then
            if getPlayerItemCount(cid, config.eventCoin) >= config.qtdCoin then
                local rand = math.random(30, 60)
                doSendMagicEffect(pos, config.effectLever)
				doSendMagicEffect(getCreaturePosition(cid), 25)
                setGlobalStorageValue(config.used_storage, (rand*0.3) + 2 + os.time())
                exhaustion.set(cid, config.storage, rand)
                doPlayerRemoveItem(cid, config.eventCoin, config.qtdCoin)
                local loop = 0
                slot1 = nil
                slot2 = nil
                slot3 = nil
                slot4 = nil
                slot5 = nil
				slot6 = nil
				slot7 = nil
								
				
                for i = 1, #config.poss do
                    if i == 4 then
                        cleanTile(1485, i)
					elseif i == 1 or i == 5 then
						cleanTile(2617, i)
					elseif i == 3 or i == 7 then
						cleanTile(2613, i)
                    else
                        cleanTile(2619, i)
                    end
                end
 
                while rand >= loop do
                    local roll = math.random(1, 200)
                    index = math.random(#config.items)
                    if roll <= config.items[index].chance then
                        local item = config.items[index]
                        loop = loop + 1
                        addEvent(raffle, loop * 300, item)
                    end
                end
                addEvent(result, (rand + 2) * 300, cid)
            else
                doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
                doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,
                                        "[ROULETTE] You must have " .. config.qtdCoin .. " " .. getItemNameById(config.eventCoin) .. " at BP!.")
            end
        else
            doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR,
                                    "Exhaustion, wait " .. exhaustion.get(cid, config.storage) .. " seconds to use roulette again!")
            return false
        end
        return true
    else
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[ROULETTE] Draw in progress, wait for it to finish to start another one.")
    end
end