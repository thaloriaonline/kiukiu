function onUse(cid, item, frompos, item2, topos)
    local commonGifts = {  
		2488,  -- Crown Legs
        2487,  -- Crown Armor
        2656,  -- Blue Robe
        2436,  -- Skull Staff
        2392,  -- Fire Sword
		2432,  -- Fire Axe
		8527,  -- Snowman Doll 10000
		2173,  -- Amulet of Loss		
		8718,  -- Key Ring
		8520,  -- devil vorga boss key
    }

    local rareGifts = {		
		8806,  -- Tibao Multitool
		8530,  -- Santa Fox 25000
		8523,  -- Cry Doll 30000
		8698,  -- Paladin Armor
		8695,  -- Focus Cape
		2492,  -- Dragon Scale Mail
		8555,  -- 25% exp Scroll
		2498,  -- Royal Helmet
		8537,  -- Casino Coin
    }

    if doRemoveItem(item.uid, 1) then
        local gifts = commonGifts

        -- Determine a probabilidade de escolher um item raro (por exemplo, 10% de chance)
        local rareChance = math.random(1, 100)
        if rareChance <= 10 then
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