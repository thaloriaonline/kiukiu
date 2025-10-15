function onUse(cid, item, frompos, item2, topos)
    local commonGifts = {        
        2112,  -- Teddy Bear 7500
        8529,  -- Santa Leech 7500  
        8531,  -- Santa Ahau 7500
		8519,  -- Falkor Boss Key
		8806,  -- Tibao MultiTool
		2536,  -- Medusa Shield
		2497,  -- Crusader Helmet
		2477,  -- Knight Legs
		2476,  -- Knight Armor
		2516,  -- Dragon Shield
    }

    local rareGifts = {		
		8554,  -- Scroll 10% Bonus Experience	
		8528,  -- Santa Teddy 15000
		2195,  -- Boots of Haste
		8537,  -- Casino Coin
    }

    if doRemoveItem(item.uid, 1) then
        local gifts = commonGifts

        -- Determine a probabilidade de escolher um item raro (por exemplo, 10% de chance)
        local rareChance = math.random(1, 100)
        if rareChance <= 5 then
            gifts = rareGifts
        end

        local randomGift = gifts[math.random(1, #gifts)]
        local itemName = getItemNameById(randomGift)
        doPlayerAddItem(cid, randomGift, 1)
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You opened your gift and received 1x " .. itemName .. ".")
        doSendMagicEffect(getPlayerPosition(cid), 13)
    end

    return true
end