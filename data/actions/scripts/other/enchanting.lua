function onUse(cid, item, fromPosition, itemEx, toPosition)
    if item.itemid == 2342 and itemEx.itemid == 2147 then
		doRemoveItem(item.uid, 1)
		doRemoveItem(itemEx.uid, 1)	
		doPlayerAddItem(cid, 8671, 1)
		doCreatureSay(cid, 'You recharged your ' .. getItemNameById(item.itemid), TALKTYPE_ORANGE_1)

	else
		doCreatureSay(cid, 'You must use it in a small ruby', TALKTYPE_ORANGE_1)
	end
	return true
end 