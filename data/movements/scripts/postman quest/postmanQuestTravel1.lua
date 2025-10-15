function onStepIn(cid, item, position, lastPosition)
	if(getPlayerStorageValue(cid, 251) < 1 and getPlayerStorageValue(cid, 250) == 1) then
		setPlayerStorageValue(cid, 251, 1)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You visited Carlin. Now head to Edron.")
	end
	return true
end