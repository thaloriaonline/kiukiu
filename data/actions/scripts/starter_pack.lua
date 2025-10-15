function onUse(cid, item, frompos, item2, topos)
	if getPlayerFreeCap(cid) <= 94 then
		doPlayerSendTextMessage(cid,22,"You need 94 cap or more to loot this!")
	return TRUE
	end	
	
    if doRemoveItem(item.uid, 1) then
	
		BAG = doPlayerAddItem(cid, 8786, 1) -- Tibao's Lightpack
			doAddContainerItem(BAG, 8796, 1) -- 1x 7 Days Premium
			doAddContainerItem(BAG, 8537, 5) -- 5x Casino Coin
			doAddContainerItem(BAG, 8801, 1) -- 1x Loot Note
			doAddContainerItem(BAG, 2173, 1) -- 1x Amulet of Loss
			doAddContainerItem(BAG, 8806, 1) -- 1x Tibao Multitool
			doAddContainerItem(BAG, 8787, 1) -- 1x Tibao Bag
			doAddContainerItem(BAG, 8095, 1) -- 1x Tibao Boots
			doAddContainerItem(BAG, 5772, 1) -- 1x Tibao Ring
			doAddContainerItem(BAG, 8725, 1) -- 1x Tibao Necklace
			doAddContainerItem(BAG, 8670, 1) -- 1x Red Skull Remover
		
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You received 1x Tibao's Lightpack with 1x 7 Days Premium, 1x Tibao Necklace, 1x Tibao Ring, 1x Tibao Boots, 1x Tibao's Bag, 1x Tibao Multitool 1x Amulet of loss, 1x Loot Note , 5x Casino Coin and 1x Red Skull Remover.")
        doSendMagicEffect(getPlayerPosition(cid), 12)
    end

    return true
end