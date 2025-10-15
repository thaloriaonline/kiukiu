function onStepIn(cid, item, position, lastPosition)
	if(getPlayerStorageValue(cid, 252) < 1 and getPlayerStorageValue(cid, 250) == 1 and getPlayerStorageValue(cid, 251) == 1) then
		setPlayerStorageValue(cid, 252, 1)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You visited Edron. Now head to Venore.")
		end
	return true
end


