function onUse(cid, item, frompos, item2, topos)

    if doRemoveItem(item.uid, 1) then
		BAG = doPlayerAddItem(cid, 8316, 1)
		doAddContainerItem(BAG, 8537, 10)
		doAddContainerItem(BAG, 8167, 1)
		doAddContainerItem(BAG, 8510, 1)
		doAddContainerItem(BAG, 2151, 25)
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You received 10x Casino Coins, 1x Squeezing Gear of Girlpower, 7 Days Premium and 25x Talons.")
        doSendMagicEffect(getPlayerPosition(cid), 12)
    end

    return true
end