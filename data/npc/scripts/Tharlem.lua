local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid)
    npcHandler:onCreatureAppear(cid)
end

function onCreatureDisappear(cid)
    npcHandler:onCreatureDisappear(cid)
    conversa = nil
end

function onCreatureSay(cid, type, msg)
    npcHandler:onCreatureSay(cid, type, msg)
end

function onThink()
    npcHandler:onThink()
end

local itemList = {
    [8515] = "postman",
    [8513] = "green djinn",
    [8514] = "blue djinn",
    [8670] = "red skull remover",
    [8561] = "beggar",
	[8573] = "champion",
	[8574] = "chaos",
	[8576] = "death",
    [8560] = "wizard",
    [8327] = "oriental",
    [8328] = "druid",
	[8577] = "elementalist",
	[8578] = "entrepreneur",
	[8580] = "grove",
	[8586] = "spirit",
	[8570] = "wayfarer",
	[8571] = "yalaharian",
	[8565] = "nightmare",
	[8325] = "golden",
	[5806] = "ferumbras",
	[8581] = "herbalist",
	[8583] = "lupine",
	[8553] = "hunter",
    [8330] = "citizen",
    [8329] = "assassin",
	[8572] = "afflicted",
    [8559] = "barbarian",
    [8558] = "warrior",
    [8557] = "nobleman",
	[5744] = "avar tar",
    [8556] = "knight",
    [8806] = "Tibao multitool",
    [8813] = "full bless sphere",
    [2173] = "amulet of loss",
    [8796] = "7 days premium",
    [8797] = "15 days premium",
    [8801] = "loot note",
    [5772] = "Tibao ring",
    [8095] = "Tibao boots",
    [8725] = "Tibao amulet",
    [8555] = "25% exp scroll",
    [8814] = "Avar Tar Book",
	[8796] = "7 days premium",
	[8797] = "15 days premium",
	[8510] = "30 days premium"
}


function creatureSayCallback(cid, type, msg)
    conversa = nil
    local casinoTicket = 8540
    local casinoCoin = 8537

    if not npcHandler:isFocused(cid) then
        return false
    end

    if msgcontains(msg:lower(), "offer") then
        npcHandler:say("I sell drinks and exchange some roulette items for {Casino Tickets}. If you have 5x Casino Tickets, I will exchange them for 1x Casino Coin.", cid)
        troca = nil
    elseif msgcontains(msg:lower(), "Casino Tickets") then
        npcHandler:say("I trade any of these items for 1x Casino Ticket: Postman Scroll, Green Djinn Scroll, Blue Djinn Scroll, Gold Converter, Sneaky Stabber of Eliteness, Squeezing Gear of Girlpower, Whacking Driller of Fate, Red Skull Remover, Beggar Outfit Scroll, Wizard Outfit Scroll, Golden Outfit Scroll, Oriental Outfit Scroll, Druid Outfit Scroll, New Citizen Outfit Scroll, Assassin Outfit Scroll, Barbarian Outfit Scroll, New Warrior Outfit Scroll, New Nobleman Outfit Scroll, New Knight Outfit Scroll.", cid)
        troca = nil
    elseif msgcontains(msg:lower(), "change") or msgcontains(msg:lower(), "casino coin") then
        npcHandler:say("Do you want to exchange 5x Casino Tickets for 1x Casino Coin?", cid)
        change = 1
    else
        for itemId, itemName in pairs(itemList) do
            if msgcontains(msg:lower(), itemName) and (conversa == nil) then
                tradeItem = itemId
                local amount = tonumber(string.match(msg, "(%d+)")) or 1
                amount = math.min(amount, 100) -- Limita a quantidade a 100
                npcHandler:say("Do you want to exchange " .. amount .. "x " .. itemName .. " for " .. amount .. "x Casino Tickets?", cid)
                conversa = 1
                troca = 1
                exchangeAmount = amount
                return true
            end
        end
    end

    if (troca == 1 and msgcontains(msg:lower(), "yes")) then
        if getPlayerItemCount(cid, tradeItem) >= exchangeAmount then
            if doPlayerRemoveItem(cid, tradeItem, exchangeAmount) then
                doPlayerAddItem(cid, casinoTicket, exchangeAmount)
                npcHandler:say("Here are your items.", cid)
                conversa = nil
				change = nil
				troca = nil
            end
        else
            npcHandler:say("You don't have enough of that item.", cid)
            conversa = nil
			change = nil
			troca = nil
        end
    elseif (conversa == 1 and msgcontains(msg:lower(), "no")) then
        npcHandler:say("No problem, if you want to change just come and talk to me!!!", cid)
        conversa = nil
		change = nil
		troca = nil
    end
	
    if (msg:lower() == "bye") then
        conversa = nil
		change = nil
		troca = nil
    end
	
    -- Verifica se o jogador quer trocar 5x Casino Tickets por 1x Casino Coin
    if (change == 1 and msgcontains(msg:lower(), "yes")) then
        if getPlayerItemCount(cid, casinoTicket) >= 5 then
            if doPlayerRemoveItem(cid, casinoTicket, 5) then
                doPlayerAddItem(cid, casinoCoin, 1)
                npcHandler:say("Here is your Casino Coin.", cid)
                change = nil
				conversa = nil
				troca = nil
            end
        else
            npcHandler:say("You don't have enough 5x Casino Tickets.", cid)
            change = nil
			conversa = nil
			troca = nil
        end
    elseif (change == 1 and msg:lower() == "no") then
        npcHandler:say("No problem, if you change your mind, just let me know.", cid)
        change = nil
		conversa = nil
		troca = nil
    end

    return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
