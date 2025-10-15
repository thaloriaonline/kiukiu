function onUse(cid, item, frompos, item2, topos) 
	if item2.itemid == 2173 then
		doRemoveItem(item2.uid, 1)
		doTransformItem(item.uid, 8120,1)
		doSendMagicEffect(topos, CONST_ME_MAGIC_BLUE)
	else
		doPlayerSendCancel(cid, "Sorry not is possible.")
	end
return true
end