local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)
local talkState = {}
local storvalue = 1015

function onCreatureAppear(cid)			npcHandler:onCreatureAppear(cid)			end
function onCreatureDisappear(cid)		npcHandler:onCreatureDisappear(cid)			end
function onCreatureSay(cid, type, msg)	npcHandler:onCreatureSay(cid, type, msg)	end
function onThink()						npcHandler:onThink()						end

	local shopModule = ShopModule:new()
		npcHandler:addModule(shopModule)
		shopModule:addSellableItem({'dragon lance'}, 2414, 9000, 'dragon lance')
		shopModule:addSellableItem({'fire axe'}, 2432, 8000, 'fire axe')
		shopModule:addSellableItem({'fire sword'}, 2392, 4000, 'fire sword')
		shopModule:addSellableItem({'war hammer'}, 2391, 1200, 'war hammer')
		shopModule:addSellableItem({'spike sword'}, 2383, 1000, 'spike sword')
		shopModule:addSellableItem({'ice rapier'}, 2396, 1000, 'ice rapier')
		shopModule:addSellableItem({'broad sword'}, 2413, 500, 'broad sword')
		shopModule:addSellableItem({'obsidian lance'}, 2425, 500, 'obsidian lance')
		shopModule:addSellableItem({'crown armor'}, 2487, 12000, 'crown armor')
		shopModule:addSellableItem({'blue robe'}, 2656, 10000, 'blue robe')
		shopModule:addSellableItem({'noble armor'}, 2486, 900, 'noble armor')
		shopModule:addSellableItem({'royal helmet'}, 2498, 30000, 'royal helmet')
		shopModule:addSellableItem({'crusader helmet'}, 2497, 6000, 'crusader helmet')
		shopModule:addSellableItem({'crown helmet'}, 2491, 2500, 'crown helmet')
		shopModule:addSellableItem({'crown legs'}, 2488, 12000, 'crown legs')
		shopModule:addSellableItem({'boots of haste'}, 2195, 30000, 'boots of haste')
		shopModule:addSellableItem({'phoenix shield'}, 2539, 16000, 'phoenix shield')
		shopModule:addSellableItem({'crown shield'}, 2519, 8000, 'crown shield')
		shopModule:addSellableItem({'dragon shield'}, 2516, 4000, 'dragon shield')
		shopModule:addSellableItem({'guardian shield'}, 2515, 2000, 'guardian shield')
		shopModule:addSellableItem({'beholder shield'}, 2518, 1200, 'beholder shield')
		shopModule:addSellableItem({"butcher's axe"}, 8612, 18000, "butcher's axe")
		shopModule:addSellableItem({"shadow sceptre"}, 8620, 10000, "shadow sceptre")
		shopModule:addSellableItem({"glorious axe"}, 8689, 3000, "glorious axe")
		shopModule:addSellableItem({"angelic axe"}, 8686, 5000, "angelic axe")
		
		shopModule:addBuyableItem({'war hammer'}, 2391, 10000, 'war hammer')
		shopModule:addBuyableItem({'spike sword'}, 2383, 8000, 'spikesword')
		shopModule:addBuyableItem({'noble armor'}, 2486, 8000, 'noble armor')
		shopModule:addBuyableItem({'beholder shield'}, 2518, 7000, 'war hammer')


function greetCallback(cid)
	if getPlayerStorageValue(cid, 1015) ~= 1 then    
        npcHandler:say("Don't disturb me human.", cid)
        return false
    else
        return true
    end
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:addModule(FocusModule:new())