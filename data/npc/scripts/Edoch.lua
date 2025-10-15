local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid)				npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) 			npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) 	npcHandler:onCreatureSay(cid, type, msg) end
function onThink() 						npcHandler:onThink() end

local shopModule = ShopModule:new()
npcHandler:addModule(shopModule)


-- Itens para vender
shopModule:addSellableItem({'crossbow'},2455,120,'crossbow')
shopModule:addSellableItem({'bow'},2456,100,'bow')

-- Itens para comprar
shopModule:addBuyableItem({'crossbow'},2455,500,'crossbow')
shopModule:addBuyableItem({'spear'},2389,10,'spear')
shopModule:addBuyableItem({'arrow'},2544,3,'arrow')
shopModule:addBuyableItem({'power bolt'},2547,200,'power bolt')
shopModule:addBuyableItem({'bolt'},2543,4,'bolt')
shopModule:addBuyableItem({'bow'},2456,400,'bow')

npcHandler:addModule(FocusModule:new())

