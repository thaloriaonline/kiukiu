local itemList = {
    [1] = { name = "scimitar", id = 2419, price = 150 },
    [2] = { name = "giant sword", id = 2393, price = 17000 },
    [3] = { name = "serpent sword", id = 2409, price = 900 },
	[4] = { name = "poison dagger", id = 2411, price = 50 },
    [5] = { name = "knight axe", id = 2430, price = 2000 },
    [6] = { name = "dragon hammer", id = 2434, price = 2000 },
	[7] = { name = "skull staff", id = 2436, price = 6000 },
    [8] = { name = "dark armor", id = 2489, price = 400 },
    [9] = { name = "knight armor", id = 2476, price = 5000 },
	[10] = { name = "dark helmet", id = 2490, price = 250 },
    [11] = { name = "warrior helmet", id = 2475, price = 5000 },
    [12] = { name = "strange helmet", id = 2479, price = 500 },	
	[13] = { name = "mystic turban", id = 2663, price = 150 },
    [14] = { name = "knight legs", id = 2477, price = 5000 },
    [15] = { name = "tower shield", id = 2528, price = 8000 },	
	[16] = { name = "black shield", id = 2529, price = 800 },
    [17] = { name = "ancient shield", id = 2532, price = 900 },
    [18] = { name = "vampire shield", id = 2534, price = 15000 },	
	[19] = { name = "dreaded cleaver", id = 8616, price = 15000 },
	[20] = { name = "onyx flail", id = 8617, price = 22000 },
	[21] = { name = "titan axe", id = 8613, price = 4000 },
	[22] = { name = "haunted blade", id = 8611, price = 8000 },
}


local buyitemList = {
    [1] = { name = "ice rapier", id = 2396, price = 5000 },
    [2] = { name = "serpent sword", id = 2409, price = 6000 },
    [3] = { name = "dark armor", id = 2489, price = 1500 },
	[4] = { name = "dark helmet", id = 2490, price = 1000 },
	[5] = { name = "ancient shield", id = 2532, price = 5000 },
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

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end

function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end

function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end

function onThink() npcHandler:onThink() end

function creatureSayCallback(cid, type, msg)
    if not npcHandler:isFocused(cid) then
        return false
    end

    if getPlayerStorageValue(cid, 1029) ~= 1 then
        return false
    end

    if (msgcontains(msg:lower(), "djanni'hah")) then
        npcHandler:say('What do you want from me, ' .. getPlayerName(cid) .. '?')
        npcHandler.focus = cid
        npcHandlerfocus = 0
    elseif (msgcontains(msg:lower(), "mission") and npcHandlerfocus == 0 and getPlayerStorageValue(cid, 8131) ~= 1) then
        npcHandler:say("So Baa'leal thinks you are up to do a mission for us? ...")
        npcHandler:say("I think he is getting old, entrusting human scum such as you are with an important mission like that. ..."
            , cid, 3000)
        npcHandler:say("Personally, I don't understand why you haven't been slaughtered right at the gates. ...", cid,
            5000)
        npcHandler:say("Anyway. Are you prepared to embark on a dangerous mission for us?", cid, 7000)
        npcHandlerfocus = 1
    elseif (msgcontains(msg:lower(), "yes") and npcHandlerfocus == 1) then
        setPlayerStorageValue(cid, 8131, 1)
        npcHandler:say("All right then, human. Have you ever heard of the 'Tears of Daraman'? ...")
        npcHandler:say("They are precious gemstones made of some unknown blue mineral and possess enormous magical power. ..."
            , cid, 3000)
        npcHandler:say("If you want to learn more about these gemstones don't forget to visit our library. ...", cid,
            5000)
        npcHandler:say("Anyway, one of them is enough to create thousands of our mighty djinn blades. ...", cid, 7000)
        npcHandler:say("Unfortunately my last gemstone broke and therefore I'm not able to create new blades anymore. ..."
            , cid
            , 9000)
        npcHandler:say("To my knowledge there is only one place where you can find these gemstones - I know for a fact that the Marid have at least one of them. ..."
            , cid, 11000)
        npcHandler:say("Well... to cut a long story short, your mission is to sneak into Ashta'daramai and to steal it. ..."
            ,
            cid, 13000)
        npcHandler:say("Needless to say, the Marid won't be too eager to part with it. Try not to get killed until you have delivered the stone to me."
            , cid, 15000)
        npcHandler.focus = cid
        npcHandlerfocus = 4
    elseif (msgcontains(msg:lower(), "no") and npcHandlerfocus == 1) then
        npcHandler:say("I wouldn't expect anything different from a human.")
        npcHandler.focus = cid
        npcHandlerfocus = 0
    elseif (
        msgcontains(msg:lower(), "mission") and getPlayerStorageValue(cid, 8131) == 1 and
            getPlayerStorageValue(cid, 10229) ~= 1) then
        npcHandler:say("You still haven't gotten the item I asked for. Go to the blue djinn fortress and bring her back.")
        npcHandler.focus = cid
        npcHandlerfocus = 0

    elseif (
        msgcontains(msg:lower(), "mission") and getPlayerStorageValue(cid, 10229) == 1 and
            getPlayerStorageValue(cid, 10230) ~= 1) then
        npcHandler:say('Did you find the tear of Daraman?')
        npcHandler.focus = cid
        npcHandlerfocus = 2
    elseif (msgcontains(msg:lower(), "yes") and npcHandlerfocus == 2) then
        if getPlayerItemCount(cid, 2346) >= 1 then
            npcHandler:say("So you have made it? You have really managed to steal a Tear of Daraman? ...")
            npcHandler:say("Amazing how you humans are just impossible to get rid of. Incidentally, you have this character trait in common with many insects and with other vermin. ..."
                , cid, 2000)
            npcHandler:say("Nevermind. I hate to say it, but it you have done us a favour, human. That gemstone will serve us well. ..."
                , cid, 4000)
            npcHandler:say("Baa'leal, wants you to talk to Malor concerning some new mission. ...", cid, 6000)
            npcHandler:say("Looks like you have managed to extended your life expectancy - for just a bit longer.", cid,
                8000)
            setPlayerStorageValue(cid, 1032, 1)
            setPlayerStorageValue(cid, 10230, 1)
            doPlayerRemoveItem(cid, 2346, 1)
            npcHandler.focus = cid
            npcHandlerfocus = 3
        elseif (msgcontains(msg:lower(), "no") and npcHandlerfocus == 2) then
            npcHandler:say("You do not have the Tear of Daraman.")
            npcHandler.focus = cid
            npcHandlerfocus = 0
        end
    elseif (
        msgcontains(msg:lower(), "mission") and getPlayerStorageValue(cid, 1032) == 1 and 
            getPlayerStorageValue(cid, 10230) == 1) then
        npcHandler:say("I have no more missions for you. See if Malor has something for you, he's at the top of the tower.")
        npcHandler.focus = cid
        npcHandlerfocus = 0
    end
	
	-- SELL ITENS
	
if msgcontains(msg:lower(), "sell") then
	for i = 1, #itemList, 1 do
		if getPlayerStorageValue(cid, 1038) >= 1 then
			if msgcontains(msg:lower(), "sell") and msgcontains(msg:lower(), itemList[i].name) then
				item = itemList[i].id	
				nome = itemList[i].name
				preco = itemList[i].price	
				quantidade = nil
				
				-- COMPRA EM QUANTIDADE -- --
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
								-- npcHandler:say("You don't have this item or item quantity specified.")
								-- break
							-- end				
					-- end
				-- end
					
				
				
				--------------------------------

				
				if quantidade == nil and getPlayerItemCount(cid, item) > 0 then	
					-- npcHandler:say("Want to sell '" .. nome .. "' for " .. preco .. " gold coins?", cid)
					doPlayerRemoveItem(cid, item, 1)
					doPlayerAddMoney(cid, preco)
					npcHandler:say("Here is your gold.", cid)
					break
				elseif quantidade == nil then
					npcHandler:say("You don't have the item or item quantity specified.") 
					break
				end	 
			end			
		else
			npcHandler:say("You have not completed the mission.", cid)
			break
		end
	end
	
	-- BUY ITENS
elseif msgcontains(msg:lower(), "buy") then	
	for i = 1, #buyitemList, 1 do
		if getPlayerStorageValue(cid, 1038) >= 1 then
			if msgcontains(msg:lower(), "buy") and msgcontains(msg:lower(), buyitemList[i].name) then				
				bitem = buyitemList[i].id
				bnome = buyitemList[i].name	
				bpreco = buyitemList[i].price	
				bquantidade = nil	
				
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
				
					if bquantidade == nil and getPlayerMoney(cid) >= bpreco then	
						-- npcHandler:say("Want to buy '" .. bnome .. "' for " .. bpreco .. " gold coins?", cid)
						doPlayerRemoveMoney(cid, bpreco)
						doPlayerAddItem(cid, bitem, 1)
						npcHandler:say("Here is your '" .. bnome .. "'.", cid)
						break
					elseif bquantidade == nil then
						npcHandler:say("You don't have enough gold.") 
						break
					end	 
					break
				
			end			
		else
			npcHandler:say("You have not completed the mission.", cid)
			break
		end
	end
end	
    return true
end

npcHandler:setMessage(MESSAGE_GREET, "What do you want from me, |PLAYERNAME|?")
npcHandler:setMessage(MESSAGE_PLACEDINQUEUE,
    "It might have escaped your limited human perception, but I am already talking to somebody else.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell, human.")
npcHandler:setMessage(MESSAGE_FAREWELL,
    "Farewell, human. When I have taken my rightful place I shall remember those who served me well. Even if they are only humans.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())