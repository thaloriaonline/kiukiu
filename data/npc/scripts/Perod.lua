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
shopModule:addSellableItem({'spear'},2389,3,'spear')
shopModule:addSellableItem({'bow'},2456,100,'bow')
shopModule:addSellableItem({'crossbow'},2455,120,'crossbow')


-- Itens para comprar
shopModule:addBuyableItem({'crossbow'},2455,500,'crossbow')
shopModule:addBuyableItem({'spear'},2389,10,'spear')
shopModule:addBuyableItem({'arrow'},2544,3,'arrow')
shopModule:addBuyableItem({'power bolt'},2547,200,'power bolt')
shopModule:addBuyableItem({'bolt'},2543,4,'bolt')
shopModule:addBuyableItem({'bow'},2456,400,'bow')
shopModule:addBuyableItem({'backpack'},3940,20,'backpack')
shopModule:addBuyableItem({'bag'},3939,5,'bag')
shopModule:addBuyableItem({'fishing rod'},2580,150,'fishing rod')
shopModule:addBuyableItem({'machete'},2420,40,'machete')
shopModule:addBuyableItem({'pick'},2553,50,'pick')
shopModule:addBuyableItem({'present'},1990,10,'present')
shopModule:addBuyableItem({'rope'},2120,50,'rope')
shopModule:addBuyableItem({'scroll'},1949,5,'scroll')
shopModule:addBuyableItem({'scythe'},2550,50,'scythe')
shopModule:addBuyableItem({'shovel'},2554,50,'shovel')
shopModule:addBuyableItem({'torch'},2050,2,'torch')


npcHandler:addModule(FocusModule:new())