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
		shopModule:addBuyableItem({'war hammer'}, 2391, 10000, 'war hammer')
		shopModule:addBuyableItem({'spike sword'}, 2383, 8000, 'spikesword')
		shopModule:addBuyableItem({'noble armor'}, 2486, 8000, 'noble armor')
		shopModule:addBuyableItem({'beholder shield'}, 2518, 7000, 'war hammer')

function greetCallback(cid)
    if (getPlayerStorageValue(cid, storvalue) < 1) then
        npcHandler:say('Reading...', cid)
        return false
    else
        return true
    end
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:addModule(FocusModule:new())













-- local itemList = {
    -- [1] = { name = "dragon lance", id = 2414, price = 9000 },
    -- [2] = { name = "fire axe", id = 2432, price = 8000 },
    -- [3] = { name = "fire sword", id = 2392, price = 4000 },	
	-- [4] = { name = "war hammer", id = 2391, price = 1200 },
    -- [5] = { name = "spike sword", id = 2383, price = 1000 },
    -- [6] = { name = "ice rapier", id = 2396, price = 1000 },	
	-- [7] = { name = "broad sword", id = 2413, price = 500 },
    -- [8] = { name = "obsidian lance", id = 2425, price = 500 },
    -- [9] = { name = "crown armor", id = 2487, price = 12000 },	
	-- [10] = { name = "blue robe", id = 2656, price = 10000 },
    -- [11] = { name = "noble armor", id = 2486, price = 900 },
    -- [12] = { name = "royal helmet", id = 2498, price = 30000 },		
	-- [13] = { name = "crusader helmet", id = 2497, price = 6000 },
    -- [14] = { name = "crown legs", id = 2488, price = 12000 },
    -- [15] = { name = "boots of haste", id = 2195, price = 30000 },		
	-- [16] = { name = "phoenix shield", id = 2539, price = 16000 },
    -- [17] = { name = "crown shield", id = 2519, price = 8000 },
    -- [18] = { name = "dragon shield", id = 2516, price = 4000 },
	-- [19] = { name = "guardian shield", id = 2515, price = 2000 },
	-- [20] = { name = "beholder shield", id = 2518, price = 1200 },
	-- [21] = { name = "crown helmet", id = 2491, price = 2500 },	
	-- [22] = { name = "butcher's axe", id = 8612, price = 18000 },
	-- [23] = { name = "shadow sceptre", id = 8620, price = 10000 },
-- }




-- local buyitemList = {
    -- [1] = { name = "war hammer", id = 2391, price = 10000 },
    -- [2] = { name = "spike sword", id = 2383, price = 8000 },
    -- [3] = { name = "noble armor", id = 2486, price = 8000 },
	-- [4] = { name = "beholder shield", id = 2518, price = 7000 },
-- }


-- local lista = {[1] = { amount = 1}, [2] = { amount = 2},  [3] = { amount = 3},  [4] = { amount = 4},  [5] = { amount = 5},  [6] = { amount = 6},  [7] = { amount = 7},  [8] = { amount = 8},  [9] = { amount = 9},  [10] = { amount = 10},  
			   -- [11] = { amount = 11}, [12] = { amount = 12},  [13] = { amount = 13},  [14] = { amount = 14},  [15] = { amount = 15},  [16] = { amount = 16},  [17] = { amount = 17},  [18] = { amount = 18},  [19] = { amount = 19},  [20] = { amount = 20},  
			   -- [21] = { amount = 21}, [22] = { amount = 22},  [23] = { amount = 23},  [24] = { amount = 24},  [25] = { amount = 25},  [26] = { amount = 26},  [27] = { amount = 27},  [28] = { amount = 28},  [29] = { amount = 29},  [30] = { amount = 30},  
			   -- [31] = { amount = 31}, [32] = { amount = 32},  [33] = { amount = 33},  [34] = { amount = 34},  [35] = { amount = 35},  [36] = { amount = 36},  [37] = { amount = 37},  [38] = { amount = 38},  [39] = { amount = 39},  [40] = { amount = 40},  
			   -- [41] = { amount = 41}, [42] = { amount = 42},  [43] = { amount = 43},  [44] = { amount = 44},  [45] = { amount = 45},  [46] = { amount = 46},  [47] = { amount = 47},  [48] = { amount = 48},  [49] = { amount = 49},  [50] = { amount = 50},  
			   -- [51] = { amount = 51}, [52] = { amount = 52},  [53] = { amount = 53},  [54] = { amount = 54},  [55] = { amount = 55},  [56] = { amount = 56},  [57] = { amount = 57},  [58] = { amount = 58},  [59] = { amount = 59},  [60] = { amount = 60},  
			   -- [61] = { amount = 61}, [62] = { amount = 62},  [63] = { amount = 63},  [64] = { amount = 64},  [65] = { amount = 65},  [66] = { amount = 66},  [67] = { amount = 67},  [68] = { amount = 68},  [69] = { amount = 69},  [70] = { amount = 70},  
			   -- [71] = { amount = 71}, [72] = { amount = 72},  [73] = { amount = 73},  [74] = { amount = 74},  [75] = { amount = 75},  [76] = { amount = 76},  [77] = { amount = 77},  [78] = { amount = 78},  [79] = { amount = 79},  [80] = { amount = 80},  
			   -- [81] = { amount = 81}, [82] = { amount = 82},  [83] = { amount = 83},  [84] = { amount = 84},  [85] = { amount = 85},  [86] = { amount = 86},  [87] = { amount = 87},  [88] = { amount = 88},  [89] = { amount = 89},  [90] = { amount = 90},  
			   -- [91] = { amount = 91}, [92] = { amount = 92},  [93] = { amount = 93},  [94] = { amount = 94},  [95] = { amount = 95},  [96] = { amount = 96},  [97] = { amount = 97},  [98] = { amount = 98},  [99] = { amount = 99},  [100] = { amount = 100},  
					   
-- }

-- local keywordHandler = KeywordHandler:new()
-- local npcHandler = NpcHandler:new(keywordHandler)
-- NpcSystem.parseParameters(npcHandler)

-- function onCreatureAppear(cid)				npcHandler:onCreatureAppear(cid) 			end
-- function onCreatureDisappear(cid) 			npcHandler:onCreatureDisappear(cid) 		end
-- function onCreatureSay(cid, type, msg) 		npcHandler:onCreatureSay(cid, type, msg) 	end
-- function onThink() 							npcHandler:onThink() 						end
-- function onPlayerEndTrade(cid)				npcHandler:onPlayerEndTrade(cid)			end
-- function onPlayerCloseChannel(cid)			npcHandler:onPlayerCloseChannel(cid)		end
-- OTServ event handling functions end


-- function creatureSayCallback(cid, type, msg)

	-- if not npcHandler:isFocused(cid) then
		-- return false
	-- end
	
		-- SELL ITENS
	
-- if msgcontains(msg:lower(), "sell") then
	-- for i = 1, #itemList, 1 do
		-- if getPlayerStorageValue(cid, 1015) >= 1 then
			-- if msgcontains(msg:lower(), "sell") and msgcontains(msg:lower(), itemList[i].name) then
				-- item = itemList[i].id	
				-- nome = itemList[i].name
				-- preco = itemList[i].price	
				-- quantidade = nil
				
				-- for j = 1, #lista, 1 do		
					-- if msgcontains(msg, lista[j].amount) then
						-- quantidade = lista[j].amount		
						-- total = preco * quantidade
							-- if getPlayerItemCount(cid, item) >= quantidade then
								-- doPlayerRemoveItem(cid, item, quantidade)
								-- doPlayerAddMoney(cid, total)
								-- npcHandler:say("Here is your gold.", cid)
								-- break
							-- elseif getPlayerItemCount(cid, item) < quantidade then
								-- npcHandler:say("You don't have the item or item quantity specified.")
								-- break
							-- end				
					-- end
				-- end

				-- if quantidade == nil and getPlayerItemCount(cid, item) > 0 then	
					-- npcHandler:say("Want to sell '" .. nome .. "' for " .. preco .. " gold coins?", cid)
					-- doPlayerRemoveItem(cid, item, 1)
					-- doPlayerAddMoney(cid, preco)
					-- npcHandler:say("Here is your gold.", cid)
					-- break
				-- elseif quantidade == nil then
					-- npcHandler:say("You don't have the item or item quantity specified.") 
					-- break
				-- end	 
			-- end			
		-- else
			-- npcHandler:say("You have not completed the mission.", cid)
			-- break
		-- end
	-- end
	
	-- BUY ITENS
-- elseif msgcontains(msg:lower(), "buy") then	
	-- for i = 1, #buyitemList, 1 do
		-- if getPlayerStorageValue(cid, 1015) >= 1 then
			-- if msgcontains(msg:lower(), "buy") and msgcontains(msg:lower(), buyitemList[i].name) then				
				-- bitem = buyitemList[i].id
				-- bnome = buyitemList[i].name	
				-- bpreco = buyitemList[i].price	
				-- bquantidade = nil	
				
				--qtd
				-- for j = 1, #lista, 1 do		
					-- if msgcontains(msg, lista[j].amount) then
						-- bquantidade = lista[j].amount		
						-- total = bpreco * bquantidade
							-- if getPlayerMoney(cid) >= total then
								-- doPlayerRemoveMoney(cid, total)
								-- for k = 1, bquantidade, 1 do
									-- doPlayerAddItem(cid, bitem, 1)
								-- end	
									-- npcHandler:say("Here is your '" .. bnome .. "'.", cid)					
								-- break
							-- elseif getPlayerItemCount(cid, bitem) < bquantidade then
								-- npcHandler:say("You don't have enough gold.")
								-- break
							-- end				
					-- end
				-- end
				--Single
				
					-- if bquantidade == nil and getPlayerMoney(cid) >= bpreco then	
						-- npcHandler:say("Want to buy '" .. bnome .. "' for " .. bpreco .. " gold coins?", cid)
						-- doPlayerRemoveMoney(cid, bpreco)
						-- doPlayerAddItem(cid, bitem, 1)
						-- npcHandler:say("Here is your '" .. bnome .. "'.", cid)
						-- break
					-- elseif bquantidade == nil then
						-- npcHandler:say("You don't have enough gold.") 
						-- break
					-- end	 
					-- break
				
			-- end			
		-- else
			-- npcHandler:say("You have not completed the mission.", cid)
			-- break
		-- end
	-- end
-- end	


-- return true
-- end


-- npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
-- npcHandler:addModule(FocusModule:new())





	