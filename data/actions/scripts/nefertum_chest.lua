function onUse(cid, item, frompos, item2, topos)
    local commonRewards = {
	2645, -- Steel Boots -
	2514, -- MMS -
	2472, -- MPA -
	8786, -- thaloria's lightpack -	
	8772, -- redlight backpack -
	8771, -- bluelight backpack -
	8770, -- yellowlight backpack -	
	8769  -- greenlight backpack -
}

	local rareRewards = {
	8820, -- doomcrusher CLUB 2 MAOS -
	8821, -- doomcleaver AXE 2 MAOS -
	8834, -- doomblade SWORD 2 MAOS -
	8842, -- doompiercer CROSSBOW 2 MAOS -
	8849  -- doomstriker BOW 1 MAO -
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
