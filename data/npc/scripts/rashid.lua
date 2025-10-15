local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid) 
  npcHandler:onCreatureAppear(cid) 
end

function onCreatureDisappear(cid) 
  npcHandler:onCreatureDisappear(cid) 
end

function onCreatureSay(cid, type, msg) 
  npcHandler:onCreatureSay(cid, type, msg)
end

function onThink() 
   npcHandler:onThink()
end
 

function creatureSayCallback(cid, type, msg)
    if not npcHandler:isFocused(cid) then
        return false
    end

    if getPlayerStorageValue(cid, 250) < 47 then
		npcHandler:say("Do not disturb me. I only speak to honest sellers.", cid)
        npcHandler:releaseFocus(cid) -- Encerra a conversa com o jogador
        return true -- Retorna true para evitar que o NPC continue a conversa
    end  

    return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())







-- local keywordHandler = KeywordHandler:new()
-- local npcHandler = NpcHandler:new(keywordHandler)
-- NpcSystem.parseParameters(npcHandler)
-- local talkState = {}
-- local storvalue = 250

-- function onCreatureAppear(cid)			npcHandler:onCreatureAppear(cid)			end
-- function onCreatureDisappear(cid)		npcHandler:onCreatureDisappear(cid)			end
-- function onCreatureSay(cid, type, msg)	npcHandler:onCreatureSay(cid, type, msg)	end
-- function onThink()						npcHandler:onThink()						end

	-- local shopModule = ShopModule:new()
		-- npcHandler:addModule(shopModule)
		-- shopModule:addSellableItem({'ancient amulet'},2142, 200,'ancient amulet')
		-- shopModule:addSellableItem({'beastslayer axe'},3962, 1500,'beastslayer axe')
		-- shopModule:addSellableItem({'bone shield'}, 2541, 80,'bone shield')
		-- shopModule:addSellableItem({'bonelord helmet'},3972, 7500,'bonelord helmet')
		-- shopModule:addSellableItem({'Castle shield'},2535, 5000,'castle shield')
		-- shopModule:addSellableItem({'crocodile boots'},3982, 1000,'crocodile boots')
		-- shopModule:addSellableItem({'crystal mace'}, 2445, 12000,'crystal mace')
		-- shopModule:addSellableItem({'crystal necklace'},2125, 400,'crystal necklace')
		-- shopModule:addSellableItem({'crystal ring'}, 2124, 250,'crystal ring')
		-- shopModule:addSellableItem({'daramanian mace'},2439, 110,'daramanian mace')
		-- shopModule:addSellableItem({'daramanian waraxe'},2440, 1000,'daramanian waraxe')
		-- shopModule:addSellableItem({'dark shield'}, 2521, 400,'dark shield')
		-- shopModule:addSellableItem({'demon shield'}, 2520, 30000,'demon shield')
		-- shopModule:addSellableItem({'demonbone amulet'},2136, 32000,'demonbone amulet')
		-- shopModule:addSellableItem({'devil helmet'}, 2462, 1000,'devil helmet')
		-- shopModule:addSellableItem({'djinn blade'}, 2451, 15000,'djinn blade')
		-- shopModule:addSellableItem({'doll'}, 2110, 200,'doll')
		-- shopModule:addSellableItem({'dragon scale mail'},2492, 40000,'dragon scale mail')
		-- shopModule:addSellableItem({'dwarven armor'},2503, 25000,'dwarven armor')
		-- shopModule:addSellableItem({'emerald bangle'},2127, 800,'emerald bangle')
		-- shopModule:addSellableItem({'epee'}, 2438, 8000,'epee')
		-- shopModule:addSellableItem({'gold ring'}, 2179, 8000,'gold ring')
		-- shopModule:addSellableItem({'golden armor'}, 2466, 20000,'golden armor')
		-- shopModule:addSellableItem({'golden legs'}, 2470, 30000,'golden legs')
		-- shopModule:addSellableItem({'guardian halberd'},2427, 11000,'guardian halberd')
		-- shopModule:addSellableItem({'hammer of wrath'},2444, 30000,'hammer of wrath')
		-- shopModule:addSellableItem({'heavy mace'}, 2452, 50000,'heavy mace')
		-- shopModule:addSellableItem({'heavy machete'},2442, 90,'heavy machete')
		-- shopModule:addSellableItem({'leopard armor'},3968, 1000,'leopard armor')
		-- shopModule:addSellableItem({'mastermind shield'},2514, 50000,'mastermind shield')
		-- shopModule:addSellableItem({'medusa shield'},2536, 9000,'medusa shield')
		-- shopModule:addSellableItem({'naginata'}, 2426, 2000,'naginata')
		-- shopModule:addSellableItem({'patched boots'},2641, 2000,'patched boots')
		-- shopModule:addSellableItem({'pharaoh sword'},2446, 23000,'pharaoh sword')
		-- shopModule:addSellableItem({'platinum amulet'},2171, 2500,'platinum amulet')
		-- shopModule:addSellableItem({'ring of the sky'},2123, 30000,'ring of the sky')
		-- shopModule:addSellableItem({'ruby necklace'},2133, 2000,'ruby necklace')
		-- shopModule:addSellableItem({'scarab amulet'},2135, 200,'scarab amulet')
		-- shopModule:addSellableItem({'scarab shield'},2540, 2000,'scarab shield')
		-- shopModule:addSellableItem({'silver brooch'},2134, 150,'silver brooch')
		-- shopModule:addSellableItem({'silver dagger'},2402, 500,'silver dagger')
		-- shopModule:addSellableItem({'steel boots'}, 2645, 30000,'steel boots')
		-- shopModule:addSellableItem({'tempest shield'},2542, 35000,'tempest shield')
		-- shopModule:addSellableItem({'voodoo doll'}, 2322, 400,'boodoo doll')
		-- shopModule:addSellableItem({'war axe'}, 2454, 12000,'war axe')
		-- shopModule:addSellableItem({'war horn'}, 2079, 8000,'war horn')
		-- shopModule:addSellableItem({'magic plate armor'}, 2472, 90000,'magic plate armor')
		-- shopModule:addSellableItem({'dragonbone staff'}, 8599, 3000,'dragonbone staff')
		-- shopModule:addSellableItem({'dragon slayer'}, 8602, 15000,'dragon slayer')
		-- shopModule:addSellableItem({'noble axe'}, 8621, 10000,'noble axe')
		-- shopModule:addSellableItem({'spiked squelcher'}, 8601, 5000,'spiked squelcher')
		-- shopModule:addSellableItem({'mercenary sword'}, 8603, 12000,'mercenary sword')
		-- shopModule:addSellableItem({'vile axe'}, 8600, 30000,'vile axe')
		-- shopModule:addSellableItem({'skull helmet'}, 8604, 40000,'skull helmet')
		-- shopModule:addSellableItem({'chaos mace'}, 8619, 9000,'chaos mace')
		-- shopModule:addSellableItem({'dreaded cleaver'}, 8616, 10000,'dreaded cleaver')
		-- shopModule:addSellableItem({'assassin dagger'}, 8610, 20000,'assassin dagger')
		-- shopModule:addSellableItem({'abyss hammer'}, 8614, 20000,'abyss hammer')
		-- shopModule:addSellableItem({'ruthless axe'}, 8606, 45000,'ruthless axe')
		-- shopModule:addSellableItem({'amber staff'}, 8618, 8000,'amber staff')
		-- shopModule:addSellableItem({'spirit cloak'}, 8622, 2000,'spirit cloak')
		-- shopModule:addSellableItem({'relic sword'}, 8608, 25000,'relic sword')
		-- shopModule:addSellableItem({'skullcracker armor'}, 8624, 18000,'skullcracker armor')
		-- shopModule:addSellableItem({'divine plate'}, 8623, 55000,'divine plate')
		-- shopModule:addSellableItem({'nightmare blade'}, 8615, 35000,'nightmare blade')
		-- shopModule:addSellableItem({'demonrage sword'}, 8607, 36000,'demonrage sword')
		-- shopModule:addSellableItem({'norse shield'}, 8673, 1500,'norse shield')		
		-- shopModule:addSellableItem({'crystal sword'}, 8688, 600,'crystal sword')		
		-- shopModule:addSellableItem({'sapphire hammer'}, 8687, 7000,'sapphire hammer')		
		-- shopModule:addSellableItem({'lunar staff'}, 8683, 5000,'lunar staff')		
		-- shopModule:addSellableItem({'wyvern fang'}, 8681, 1500,'wyvern fang')		
		-- shopModule:addSellableItem({'mammoth whopper'}, 8713, 300,'mammoth whopper')		
		-- shopModule:addSellableItem({'furry club'}, 8685, 1000,'furry club')		
		-- shopModule:addSellableItem({'diamond sceptre'}, 8714, 3000,'diamond sceptre')		
		-- shopModule:addSellableItem({'light shovel'}, 8675, 300,'light shovel')		
		-- shopModule:addSellableItem({'pirate boots'}, 8702, 3000,'pirate boots')		
		-- shopModule:addSellableItem({'fur boots'}, 8690, 2000,'fur boots')		
		-- shopModule:addSellableItem({'ragnir helmet'}, 8692, 400,'ragnir helmet')		
		-- shopModule:addSellableItem({'krimhorn helmet'}, 8691, 200,'krimhorn helmet')		
		-- shopModule:addSellableItem({"brutetamer's staff"}, 8679, 1500,"brutetamer's staff")		
		-- shopModule:addSellableItem({'mammoth fur cape'}, 8693, 6000,'mammoth fur cape')		
		-- shopModule:addSellableItem({'mammoth fur shorts'}, 8694, 850,'mammoth fur shorts')		
		-- shopModule:addSellableItem({'bonebreaker'}, 8684, 10000,'bonebreaker')		
		-- shopModule:addSellableItem({'berserker'}, 8680, 40000,'berserker')		
		-- shopModule:addSellableItem({'jade hammer'}, 8682, 25000,'jade hammer')		
		-- shopModule:addSellableItem({'hibiscus dress'}, 8697, 2500,'hibiscus dress')		
		-- shopModule:addSellableItem({'focus cape'}, 8695, 5000,'focus cape')		
		-- shopModule:addSellableItem({'batwing hat'}, 8701, 8000,'batwing hat')		
		-- shopModule:addSellableItem({'tortoise shield'}, 8678, 150,'tortoise shield')		
		-- shopModule:addSellableItem({'paladin armor'}, 8698, 15000,'paladin armor')
		-- shopModule:addSellableItem({'elvish bow'}, 5751, 2000,'elvish bow')
		-- shopModule:addSellableItem({'dragon lord trophy'}, 8609, 10000,'dragon lord trophy')
		-- shopModule:addSellableItem({'orcish maul'}, 5420, 6000,'orcish maul')
		-- shopModule:addSellableItem({'headchopper'}, 5416, 6000,'headchopper')
		-- shopModule:addSellableItem({'blacksteel sword'}, 5421, 6000,'blacksteel sword')
		-- shopModule:addSellableItem({'cranial basher'}, 5422, 30000,'cranial basher')
		-- shopModule:addSellableItem({'mystic blade'}, 5417, 30000,'mystic blade')
		-- shopModule:addSellableItem({'blessed sceptre'}, 5423, 40000,'blessed sceptre')
		-- shopModule:addSellableItem({'royal axe'}, 5424, 40000,'royal axe')
		-- shopModule:addSellableItem({'the justice seeker'}, 5419, 40000,'the justice seeker')
		-- shopModule:addSellableItem({'belted cape'}, 8696, 500,'belted cape')
		

-- function greetCallback(cid)
    -- if (getPlayerStorageValue(cid, 250) < 47) then   
        -- npcHandler:say("Do not disturb me. I only speak to honest sellers.", cid)
        -- return false
    -- else
        -- return true
    -- end
-- end

-- npcHandler:setCallback(CALLBACK_GREET, greetCallback)
-- npcHandler:addModule(FocusModule:new())