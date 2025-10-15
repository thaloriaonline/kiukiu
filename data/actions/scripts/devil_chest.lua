function onUse(cid, item, frompos, item2, topos)
    local commonRewards = {
	2497, -- Cruzader Helmet
	2488, -- Crown Legs
	2656, -- Blue Robe
	8726, -- Sudden Backpack
	8727, -- Ultimate Backpack
	8729, -- Explosion Backpack
	8731  -- Great Fireball Backpack
}

	local rareRewards = {
	8744, -- Vorgas Backpack
	5805, -- Vorgas Spellbook
	8115, -- Vorgas Shield
	5779, -- Vorgas Plate
	5783, -- Vorgas Leather Armor
	8130, -- Vorgas Robe
	8670, -- Red Skull Remover
	8555, -- 25% Exp Scroll
	
}

    if doRemoveItem(item.uid, 1) then
        local gifts = commonRewards

        -- Determine a probabilidade de escolher um item raro (por exemplo, 5% de chance)
        local rareChance = math.random(1, 100)
        if rareChance <= 5 then
            gifts = rareRewards
        end

        local randomGift = gifts[math.random(1, #gifts)]
        local itemName = getItemNameById(randomGift)
        doPlayerAddItem(cid, randomGift, 1)
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You received a " .. itemName .. ".")
        doSendMagicEffect(getPlayerPosition(cid), 13)
    end

    return true
end
