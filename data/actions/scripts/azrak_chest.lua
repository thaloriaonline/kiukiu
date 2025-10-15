function onUse(cid, item, frompos, item2, topos)
    local commonRewards = {
	8733, -- Fire Bomb Backpack -
	8732, -- Desintegrate Backpack -
	8730, -- Destroy Backpack -
	8728, -- Magic Wall Backpack -	
	2470, -- Golden Legs -
	2492, -- Dragon Scale Mail -
	2195  -- Boots of Haste -	
}

	local rareRewards = {
	8554, -- 50% exp Scroll 1h -		
	8537, -- Casino Coin -
	8756, -- azrakpiercer -
	8755, -- azrak wrathful smasher -
	8754, -- azrak furyblade -
	8753, -- azrak precision bow -
	8752, -- azrak waraxe -
	8750  -- azrak backpack -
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
