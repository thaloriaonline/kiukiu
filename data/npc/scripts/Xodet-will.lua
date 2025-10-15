local buyitemList = {
    [1] = { name = "bp lf", id = 2006, price = 1220, carga = 10, cap=55, cor=2000},
	[2] = { name = "bp mf", id = 2006, price = 2020, carga = 7, cap=55, cor=2001}, 
	[3] = { name = "bp br", id = 2260, price = 220, carga = 1, cap=43, cor=1988},
	[4] = { name = "bp uh", id = 2273, price = 4020, carga = 1, cap=43, cor=2002},
	[5] = { name = "bp gfb", id = 2304, price = 4020, carga = 2, cap=43, cor=2000},
	[6] = { name = "bp hmm", id = 2311, price = 2520, carga = 5, cap=43, cor=2001},
	[7] = { name = "bp explosion", id = 2313, price = 7020, carga = 3, cap=43, cor=2001},
	[8] = { name = "bp sd", id = 2268, price = 9020, carga = 1, cap=43, cor=2003},
	[9] = { name = "bp blank", id = 2260, price = 220, carga = 1, cap=43, cor=1988},
}

local lista = {[1] = { amount = 1}, [2] = { amount = 2},  [3] = { amount = 3},  [4] = { amount = 4},  [5] = { amount = 5},  [6] = { amount = 6},  [7] = { amount = 7},  [8] = { amount = 8},  [9] = { amount = 9},  [10] = { amount = 10},  
			   [11] = { amount = 11}, [12] = { amount = 12},  [13] = { amount = 13},  [14] = { amount = 14},  [15] = { amount = 15},  [16] = { amount = 16},  [17] = { amount = 17},  [18] = { amount = 18},  [19] = { amount = 19},  [20] = { amount = 20},  
			   [21] = { amount = 21}, [22] = { amount = 22},  [23] = { amount = 23},  [24] = { amount = 24},  [25] = { amount = 25},  [26] = { amount = 26},  [27] = { amount = 27},  [28] = { amount = 28},  [29] = { amount = 29},  [30] = { amount = 30},  
			   [31] = { amount = 31}, [32] = { amount = 32},  [33] = { amount = 33},  [34] = { amount = 34},  [35] = { amount = 35},  [36] = { amount = 36},  [37] = { amount = 37},  [38] = { amount = 38},  [39] = { amount = 39},  [40] = { amount = 40},  
			   [41] = { amount = 41}, [42] = { amount = 42},  [43] = { amount = 43},  [44] = { amount = 44},  [45] = { amount = 45},  [46] = { amount = 46},  [47] = { amount = 47},  [48] = { amount = 48},  [49] = { amount = 49},  [50] = { amount = 50},  
			   [51] = { amount = 51}, [52] = { amount = 52},  [53] = { amount = 53},  [54] = { amount = 54},  [55] = { amount = 55},  [56] = { amount = 56},  [57] = { amount = 57},  [58] = { amount = 58},  [59] = { amount = 59},  [60] = { amount = 60},  
			   [61] = { amount = 61}, [62] = { amount = 62},  [63] = { amount = 63},  [64] = { amount = 64},  [65] = { amount = 65},  [66] = { amount = 66},  [67] = { amount = 67},  [68] = { amount = 68},  [69] = { amount = 69},  [70] = { amount = 70},  
			   [71] = { amount = 71}, [72] = { amount = 72},  [73] = { amount = 73},  [74] = { amount = 74},  [75] = { amount = 75},  [76] = { amount = 76},  [77] = { amount = 77},  [78] = { amount = 78},  [79] = { amount = 79},  [80] = { amount = 80},  
			   [81] = { amount = 81}, [82] = { amount = 82},  [83] = { amount = 83},  [84] = { amount = 84},  [85] = { amount = 85},  [86] = { amount = 86},  [87] = { amount = 87},  [88] = { amount = 88},  [89] = { amount = 89},  [90] = { amount = 90},  
			   [91] = { amount = 91}, [92] = { amount = 92},  [93] = { amount = 93},  [94] = { amount = 94},  [95] = { amount = 95},  [96] = { amount = 96},  [97] = { amount = 97},  [98] = { amount = 98},  [99] = { amount = 99},  [100] = { amount = 100},  
					   
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

-- OTServ event handling functions start
function onCreatureAppear(cid)				npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) 			npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) 	npcHandler:onCreatureSay(cid, type, msg) end
function onThink() 						npcHandler:onThink() end
-- OTServ event handling functions end

function creatureSayCallback(cid, type, msg)
	if not npcHandler:isFocused(cid) then
		return false
	end

	-- BUY ITENS
if msgcontains(msg, "comprar") then	
	for i = 1, #buyitemList, 1 do
		if msgcontains(msg, "comprar") and msgcontains(msg, buyitemList[i].name) then				
			bitem = buyitemList[i].id
			bnome = buyitemList[i].name	
			bpreco = buyitemList[i].price	
			bcarga = buyitemList[i].carga	
			bcap = buyitemList[i].cap
			bcor =  buyitemList[i].cor
			bquantidade = nil	
			
			--qtd
			for j = 1, #lista, 1 do		
				if msgcontains(msg, lista[j].amount) then
					bquantidade = lista[j].amount		
					total = bpreco * bquantidade
					captotal = bquantidade * bcap
						if getPlayerFreeCap(cid) >= captotal then
							if getPlayerMoney(cid) >= total then
								for o=1, bquantidade, 1 do
									purple2_bp = doPlayerAddItem(cid, bcor, 1)	
										for u=1, 20, 1 do
											doAddContainerItem(purple2_bp, bitem, bcarga)
										end															
								end
								doPlayerRemoveMoney(cid, total)
								npcHandler:say("Here is your backpacks of " .. bnome .. ".", cid)
								talk_state = 0
								break
							elseif getPlayerItemCount(cid, bitem) < bquantidade then
								npcHandler:say("You don't have enough gold.")
								break
							end	
						else
							npcHandler:say("You don't have capacity.")
							break
						end
				end
			end
			--Single
				if getPlayerFreeCap(cid) >= bcap then
					if bquantidade == nil and getPlayerMoney(cid) >= bpreco then	
						-- npcHandler:say("Want to buy '" .. bnome .. "' for " .. bpreco .. " gold coins?", cid)
						doPlayerRemoveMoney(cid, bpreco)
						purple2_bp = doPlayerAddItem(cid, bcor, 1)
							for g=1, 20, 1 do
								doAddContainerItem(purple2_bp, bitem, bcarga)
							end
						npcHandler:say("Here is your backpack of " .. bnome .. ".", cid)
						break
					elseif bquantidade == nil then
						npcHandler:say("You don't have enough gold.") 
						break
					end	
				else
					npcHandler:say("You don't have capacity.")
					break
				end
				break
			
		end			
	end
end	

		return TRUE
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())