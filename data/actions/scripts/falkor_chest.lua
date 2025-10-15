function onUse(cid, item, frompos, item2, topos)
    local commonRewards = {
    8734, -- Hmm Backpack
    8735, -- Paralyze Backpack
    8737, -- Poison Bomb Backpack
    8738, -- Energy Bomb Backpack
    2476, -- Knight Armor
    2477, -- Knight Legs
    2475  -- Warrior Helmet
}

	local rareRewards = {
    5793, -- Titans Crossbow
    5795, -- Bow of Relic
    8154, -- Skull Chopper Axe
    8145, -- Basher Hammer
    5756  -- Claymore Sword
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
