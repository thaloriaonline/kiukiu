local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid)				npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) 			npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) 	npcHandler:onCreatureSay(cid, type, msg) end
function onThink() 						npcHandler:onThink() end

local shopModule = ShopModule:new()
npcHandler:addModule(shopModule)

-- Items Rookgaard by Rodrigo (Nottinghster)

-- Itens para vender
shopModule:addSellableItem({'hand axe'},2380,5,'hand axe')
shopModule:addSellableItem({'short sword'},2406,10,'short sword')
shopModule:addSellableItem({'sickle'},2405,3,'sickle')
shopModule:addSellableItem({'dagger'},2379,2,'dagger')
shopModule:addSellableItem({'spear'},2389,3,'spear')
shopModule:addSellableItem({'rapier'},2384,5,'rapier')
shopModule:addSellableItem({'axe'},2380,7,'axe')
shopModule:addSellableItem({'machete'},2420,6,'machete')
shopModule:addSellableItem({'hatchet'},2388,25,'hatchet')
shopModule:addSellableItem({'scythe'},2550,3,'scythe')
shopModule:addSellableItem({'katana'},2412,35,'katana')
shopModule:addSellableItem({'sabre'},2385,12,'sabre')
shopModule:addSellableItem({'sword'},2376,25,'sword')
shopModule:addSellableItem({'mace'},2398,30,'mace')
shopModule:addSellableItem({'rope'},2120,8,'rope')

-- Itens para comprar
shopModule:addBuyableItem({'hand axe'},2380,8,'hand axe')
shopModule:addBuyableItem({'spear'},2389,10,'spear')
shopModule:addBuyableItem({'rapier'},2384,15,'rapier')
shopModule:addBuyableItem({'short sword'},2406,30,'short sword')
shopModule:addBuyableItem({'sabre'},2385,25,'sabre')
shopModule:addBuyableItem({'scythe'},2550,12,'scythe')
shopModule:addBuyableItem({'dagger'},2379,5,'dagger')
shopModule:addBuyableItem({'sickle'},2405,8,'sickle')
shopModule:addBuyableItem({'axe'},2386,20,'axe')
shopModule:addBuyableItem({'torch'},2050,2,'torch')
shopModule:addBuyableItem({'rope'},2120,50,'rope')

npcHandler:addModule(FocusModule:new())