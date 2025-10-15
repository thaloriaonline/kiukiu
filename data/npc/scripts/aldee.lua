local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid)			npcHandler:onCreatureAppear(cid)			end
function onCreatureDisappear(cid)		npcHandler:onCreatureDisappear(cid)			end
function onCreatureSay(cid, type, msg)	npcHandler:onCreatureSay(cid, type, msg)	end
function onThink()						npcHandler:onThink()						end

function creatureSayCallback(cid, type, msg)
	if not npcHandler:isFocused(cid) then
		return false
	end
	
	-- NPC Al Dee feito por Rodrigo (Nottinghster)
	-- Inicio Al Dee NPC
	
	if msgcontains(msg, 'pick') then
	npcHandler:say('Picks are hard to come by. I trade them only for high quality small axes. Do you want to trade?')
	talk_state = 1
	
	elseif msgcontains(msg, 'yes') and talk_state == 1 and getPlayerItemCount(cid,2559) >= 1 then
	npcHandler:say('Splendid! Here take your pickaxe.')
	doPlayerRemoveItem(cid,2559,1)
	doPlayerAddItem(cid,2553,1)
       setPlayerStorageValue(cid,3029,1)
	talk_state = 0
	elseif msgcontains(msg, 'yes') and talk_state == 1 and getPlayerItemCount(cid,2559) == 0 then
	npcHandler:say('Sorry, I am looking for a SMALL axe.')
	talk_state = 0
	elseif msgcontains(msg, 'no') and talk_state == 1 then
	npcHandler:say('Well, then not.')
	talk_state = 0
	
	end
	-- Final Al Dee NPC
	-- NPC Al Dee feito por Rodrigo (Nottinghster)
	return true
end

local shopModule = ShopModule:new()
npcHandler:addModule(shopModule)

--Sellable
shopModule:addSellableItem({'rope'},2120,8,'rope')
shopModule:addSellableItem({'fishing rod'},2580,1,'fishing rod')
shopModule:addSellableItem({'shovel'},2554,8,'shovel')

--Buyable
shopModule:addBuyableItem({'bag'},1987,4,'bag')
shopModule:addBuyableItem({'fishing rod'},2580,150,'fishing rod')
shopModule:addBuyableItem({'scroll'},1949,5,'scroll')
shopModule:addBuyableItem({'shovel'},2554,10,'shovel')
shopModule:addBuyableItem({'backpack'},1988,10,'backpack')
shopModule:addBuyableItem({'scythe'},2550,12,'scythe')
shopModule:addBuyableItem({'rope'},2120,50,'rope')
shopModule:addBuyableItem({'torch'},2050,2,'torch')

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())