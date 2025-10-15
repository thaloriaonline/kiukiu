function onUse(cid, item, fromPosition, itemEx, toPosition)
    if item.itemid == 8169 and itemEx.itemid == 2147 then -- Small Ruby
		doRemoveItem(item.uid, 1)
		doRemoveItem(itemEx.uid, 1)  -- Remover o Small Ruby (itemEx) do chão
		doPlayerAddItem(cid, 8721, 1)
		doCreatureSay(cid, 'You recharged your ' .. getItemNameById(item.itemid), TALKTYPE_ORANGE_1)
	elseif item.itemid == 8169 and itemEx.itemid == 2150 then -- Small Amethyst
		doRemoveItem(item.uid, 1)
		doRemoveItem(itemEx.uid, 1)  -- Remover o Small Amethyst (itemEx) do chão
		doPlayerAddItem(cid, 8720, 1)
		doCreatureSay(cid, 'You recharged your ' .. getItemNameById(item.itemid), TALKTYPE_ORANGE_1)
	elseif item.itemid == 8169 and itemEx.itemid == 2149 then -- Small Emerald
		doRemoveItem(item.uid, 1)
		doRemoveItem(itemEx.uid, 1)  -- Remover o Small Emerald (itemEx) do chão
		doPlayerAddItem(cid, 8719, 1)
		doCreatureSay(cid, 'You recharged your ' .. getItemNameById(item.itemid), TALKTYPE_ORANGE_1)
	elseif item.itemid == 8169 and itemEx.itemid == 2146 then -- Small Sapphire
		doRemoveItem(item.uid, 1)
		doRemoveItem(itemEx.uid, 1)  -- Remover o Small Sapphire (itemEx) do chão
		doPlayerAddItem(cid, 8722, 1)
		doCreatureSay(cid, 'You recharged your ' .. getItemNameById(item.itemid), TALKTYPE_ORANGE_1)
	else
		doCreatureSay(cid, 'You must use it in a jewel', TALKTYPE_ORANGE_1)
	end
	return true
end 