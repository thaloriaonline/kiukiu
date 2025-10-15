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
shopModule:addSellableItem({'leather armor'},2467,5,'leather armor')
shopModule:addSellableItem({'chain armor'},2464,40,'chain armor')
shopModule:addSellableItem({'brass helmet'},2460,22,'brass helmet')
shopModule:addSellableItem({'leather helmet'},2461,3,'leather helmet')
shopModule:addSellableItem({'leather legs'},2649,2,'leather legs')
shopModule:addSellableItem({'legion helmet'},2480,22,'legion helmet')
shopModule:addSellableItem({'viking helmet'},2473,25,'viking helmet')
shopModule:addSellableItem({'chain helmet'},2458,12,'chain helmet')
shopModule:addSellableItem({'studded helmet'},2482,20,'studded helmet')
shopModule:addSellableItem({'studded legs'},2468,15,'studded legs')
shopModule:addSellableItem({'studded armor'},2484,10,'studded armor')
shopModule:addSellableItem({'wooden shield'},2512,3,'wooden shield')
shopModule:addSellableItem({'studded shield'},2526,16,'studded shield')
shopModule:addSellableItem({'brass shield'},2511,25,'brass shield')
shopModule:addSellableItem({'plate shield'},2510,40,'plate shield')
shopModule:addSellableItem({'copper shield'},2530,50,'copper shield')
shopModule:addSellableItem({'leather boots'},2643,2,'leather boots')
shopModule:addSellableItem({'doublet'},2485,3,'doublet')

-- Itens para comprar
shopModule:addBuyableItem({'leather armor'},2467,25,'leather armor')
shopModule:addBuyableItem({'leather legs'},2649,10,'leather legs')
shopModule:addBuyableItem({'leather helmet'},2461,12,'leather helmet')
shopModule:addBuyableItem({'studded helmet'},2482,63,'studded helmet')
shopModule:addBuyableItem({'chain helmet'},2458,52,'chain helmet')
shopModule:addBuyableItem({'wooden shield'},2512,15,'wooden shield')
shopModule:addBuyableItem({'studded shield'},2526,50,'sttuded shield')
shopModule:addBuyableItem({'jacket'},2650,10,'jacket')
shopModule:addBuyableItem({'coat'},2651,8,'coat')
shopModule:addBuyableItem({'doublet'},2485,16,'doublet')

npcHandler:addModule(FocusModule:new())