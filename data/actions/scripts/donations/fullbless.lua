function onUse(cid, item, itemEx, toPosition)
	if(getPlayerBlessing(cid, 1) and getPlayerBlessing(cid, 2) and getPlayerBlessing(cid, 3) and getPlayerBlessing(cid, 4) and getPlayerBlessing(cid, 5)) then
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You already have been blessed by five gods!")
		doSendMagicEffect(toPosition, CONST_ME_POFF)
		return true
	else
		if doRemoveItem(item.uid, 1) then
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have been blessed by all five gods!")
			doPlayerAddBlessing(cid, 1)
			doPlayerAddBlessing(cid, 2)
			doPlayerAddBlessing(cid, 3)
			doPlayerAddBlessing(cid, 4)
			doPlayerAddBlessing(cid, 5)
		end
	end
return true
end