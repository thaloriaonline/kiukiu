function onUse(cid, item, frompos, item2, topos)
    local commonGifts = {        
        8555,  -- 25% exp		
		8521,  -- azrak kormok boss key		
        8806,  -- Tibao MultiTool
        8515,  -- Postman Rashid Scroll
        8513,  -- Green Djinn Scroll
        8514,  -- Blue Djinn Scroll		
		8095,  -- Tibao Boots
		5772,  -- Tibao Ring
		8120,  -- Tibao Necklace
		8814,  -- avar tar book
		8813,  -- full bless sphere
    }

    local rareGifts = {
        8532,  -- Santa Doll 40000
        8537,  -- Casino Coin
		8555,  -- 25% exp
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
